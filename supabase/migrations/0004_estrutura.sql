-- Melhorias na estrutura do banco (dez/2026).
-- 1) Orçamentos protegidos: número que não se repete, salvar nunca sobrescreve
--    outro orçamento nem a alteração de outra pessoa, mark-up ligado ao orçamento
--    (cada orçamento continua com o seu próprio mark-up) e histórico de alterações.
-- 2) Data do orçamento como data de verdade, navegação pelo número e busca rápida.
-- 3) CNPJ dos clientes só com números, corrigido e sem repetir daqui em diante.
-- 4) Materiais, preços, configurações e importação só para administradores.
-- Rode depois do 0003_busca_cnpj.sql. Tudo roda numa transação: se algo falhar, nada muda.

begin;

create extension if not exists pg_trgm with schema extensions;

-- ---------------------------------------------------------------
-- Funções de apoio
-- ---------------------------------------------------------------
create or replace function public.email_atual()
returns text language sql stable set search_path = '' as $$
  select nullif(lower(coalesce(auth.jwt() ->> 'email', '')), '');
$$;

-- "07/12/26" ou "07/12/2026" -> data; texto inválido -> null.
create or replace function public.data_br(t text)
returns date language plpgsql immutable set search_path = '' as $$
declare m text[]; a integer;
begin
  m := regexp_match(trim(coalesce(t, '')), '^(\d{1,2})/(\d{1,2})/(\d{2}|\d{4})$');
  if m is null then return null; end if;
  a := m[3]::integer;
  if length(m[3]) = 2 then a := a + case when a <= 69 then 2000 else 1900 end; end if;
  return make_date(a, m[2]::integer, m[1]::integer);
exception when others then return null;
end $$;

-- Número de um campo do registro (aceita número ou texto "1.234,56"); senão 0.
create or replace function public.num(v jsonb)
returns numeric language plpgsql immutable set search_path = '' as $$
declare t text;
begin
  if v is null then return 0; end if;
  if jsonb_typeof(v) = 'number' then return (v #>> '{}')::numeric; end if;
  t := trim(v #>> '{}');
  if t = '' then return 0; end if;
  if t like '%,%' then t := replace(replace(t, '.', ''), ',', '.'); end if;
  return t::numeric;
exception when others then return 0;
end $$;

create or replace function public.formatar_cnpj(d text)
returns text language sql immutable set search_path = '' as $$
  select case length(d)
    when 14 then regexp_replace(d, '^(\d{2})(\d{3})(\d{3})(\d{4})(\d{2})$', '\1.\2.\3/\4-\5')
    when 11 then regexp_replace(d, '^(\d{3})(\d{3})(\d{3})(\d{2})$', '\1.\2.\3-\4')
    else d end;
$$;

-- ---------------------------------------------------------------
-- Histórico: a versão anterior de cada registro alterado ou excluído
-- ---------------------------------------------------------------
create table if not exists public.historico (
  id bigint generated always as identity primary key,
  tabela text not null,
  chave text not null,
  operacao text not null,
  dados_antes jsonb not null,
  em timestamptz not null default now(),
  por text
);
create index if not exists ix_hist_chave on public.historico (tabela, chave, em desc);
alter table public.historico enable row level security;
revoke all on public.historico from anon, authenticated;
grant select on public.historico to authenticated;
grant all on public.historico to service_role;
drop policy if exists historico_leitura on public.historico;
create policy historico_leitura on public.historico for select to authenticated using (public.autorizado());

create or replace function public.guardar_historico()
returns trigger language plpgsql security definer set search_path = '' as $$
declare antes jsonb := to_jsonb(old); depois jsonb;
begin
  if TG_OP = 'UPDATE' then
    depois := to_jsonb(new);
    -- só guarda quando o conteúdo mudou (não por causa de versão ou data de gravação)
    if (antes - 'versao' - 'atualizado_em' - 'atualizado_por') = (depois - 'versao' - 'atualizado_em' - 'atualizado_por') then
      return null;
    end if;
  end if;
  -- a senha do mark-up não vai para o histórico
  if TG_TABLE_NAME = 'config' and antes ->> 'chave' = 'senha_markup' then return null; end if;
  insert into public.historico (tabela, chave, operacao, dados_antes, por)
  values (TG_TABLE_NAME,
          coalesce(antes ->> 'numero', antes ->> 'cod', antes ->> 'chave', ''),
          case TG_OP when 'DELETE' then 'exclusão' else 'alteração' end,
          antes, public.email_atual());
  return null;
end $$;
revoke all on function public.guardar_historico() from public, anon, authenticated;

-- ---------------------------------------------------------------
-- 1 e 2) Orçamentos
-- ---------------------------------------------------------------
alter table public.orcamentos add column if not exists versao integer not null default 1;
alter table public.orcamentos add column if not exists criado_em timestamptz;
alter table public.orcamentos add column if not exists criado_por text;
alter table public.orcamentos add column if not exists data_orc date;
alter table public.orcamentos add column if not exists cliente_dig text
  generated always as (regexp_replace(coalesce(cliente_cod, ''), '\D', '', 'g')) stored;

-- Preenche os orçamentos que já existem (antes de ligar os gatilhos).
update public.orcamentos
   set data_orc = public.data_br(data),
       criado_em = coalesce(criado_em, (public.data_br(data)::timestamp + time '12:00') at time zone 'America/Sao_Paulo', atualizado_em);

-- Ao gravar: colunas de resumo tiradas do registro, data, versão e quem/quando.
create or replace function public.orcamento_antes_de_gravar()
returns trigger language plpgsql set search_path = '' as $$
begin
  new.numero := trim(new.numero);
  new.cliente_cod := trim(coalesce(new.dados ->> 'A01', ''));
  new.cliente := trim(coalesce(new.dados ->> 'CLI', ''));
  new.referencia := trim(coalesce(new.dados ->> 'A03A', ''));
  new.descricao := trim(coalesce(new.dados ->> 'A03', ''));
  new.data := trim(coalesce(new.dados ->> 'ADT', ''));
  new.quantidade := public.num(new.dados -> 'A04');
  new.preco_unit := public.num(new.dados -> 'A50');
  new.total := public.num(new.dados -> 'A51');
  new.data_orc := public.data_br(new.data);
  if TG_OP = 'INSERT' then
    new.versao := 1;
    new.criado_em := coalesce(new.criado_em, now());
    new.criado_por := coalesce(new.criado_por, public.email_atual());
  else
    new.versao := old.versao + 1;
    new.criado_em := old.criado_em;
    new.criado_por := old.criado_por;
  end if;
  new.atualizado_em := now();
  new.atualizado_por := coalesce(public.email_atual(), new.atualizado_por);
  return new;
end $$;
drop trigger if exists orcamento_antes_de_gravar on public.orcamentos;
create trigger orcamento_antes_de_gravar before insert or update on public.orcamentos
  for each row execute function public.orcamento_antes_de_gravar();
drop trigger if exists historico on public.orcamentos;
create trigger historico after update or delete on public.orcamentos
  for each row execute function public.guardar_historico();

-- Mark-up: um por orçamento, ligado a ele e apagado junto.
delete from public.markup m where not exists (select 1 from public.orcamentos o where o.numero = m.numero);
alter table public.markup drop constraint if exists markup_orcamento_fk;
alter table public.markup add constraint markup_orcamento_fk
  foreign key (numero) references public.orcamentos (numero) on delete cascade on update cascade;
drop trigger if exists historico on public.markup;
create trigger historico after update or delete on public.markup
  for each row execute function public.guardar_historico();

-- Número do orçamento: sequência do banco, nunca repete (mesmo com várias pessoas ao mesmo tempo).
create sequence if not exists public.orcamento_numero_seq;
select setval('public.orcamento_numero_seq', greatest((select coalesce(max(numero_int), 0) from public.orcamentos), 1));
revoke all on sequence public.orcamento_numero_seq from public, anon, authenticated;

create or replace function public.proximo_numero()
returns text language plpgsql volatile security definer set search_path = '' as $$
declare n bigint;
begin
  if not public.autorizado() then raise exception 'Sem permissão'; end if;
  loop
    n := nextval('public.orcamento_numero_seq');
    exit when not exists (select 1 from public.orcamentos o where o.numero_int = n);
  end loop;
  return lpad(n::text, 5, '0');
end $$;
revoke execute on function public.proximo_numero() from public, anon;
grant execute on function public.proximo_numero() to authenticated;

-- Salvar orçamento + mark-up juntos (tudo ou nada).
-- p_versao nulo = orçamento novo: nunca sobrescreve um número que já existe.
-- p_versao = versão que estava aberta: se outra pessoa salvou antes, não grava.
create or replace function public.salvar_orcamento(p_dados jsonb, p_markup jsonb, p_versao integer)
returns table (numero text, versao integer)
language plpgsql security invoker set search_path = '' as $$
#variable_conflict use_column
declare
  v_num text := trim(coalesce(p_dados ->> 'A02', ''));
  v_ver integer;
  v_por text;
  v_em timestamptz;
begin
  if v_num = '' then raise exception 'Orçamento sem número'; end if;
  -- campos internos da tela (começam com _) não são gravados
  p_dados := p_dados - coalesce((select array_agg(k) from jsonb_object_keys(p_dados) k where k like '\_%'), '{}'::text[]);
  if p_versao is null then
    begin
      insert into public.orcamentos (numero, dados) values (v_num, p_dados)
      returning orcamentos.versao into v_ver;
    exception when unique_violation then
      raise exception 'O número % já é de outro orçamento. Nada foi sobrescrito: clique em Novo para pegar outro número.', v_num;
    end;
  else
    update public.orcamentos o set dados = p_dados
     where o.numero = v_num and o.versao = p_versao
    returning o.versao into v_ver;
    if not found then
      select o.atualizado_por, o.atualizado_em into v_por, v_em from public.orcamentos o where o.numero = v_num;
      if not found then
        raise exception 'O orçamento % não existe mais (foi excluído). Nada foi salvo.', v_num;
      end if;
      raise exception 'O orçamento % foi salvo por % em % depois que você o abriu. Para não apagar essa alteração, nada foi salvo: abra o orçamento de novo e refaça a sua mudança.',
        v_num, coalesce(v_por, 'outra pessoa'), to_char(v_em at time zone 'America/Sao_Paulo', 'DD/MM/YYYY "às" HH24:MI');
    end if;
  end if;
  if p_markup is not null then
    insert into public.markup (numero, dados) values (v_num, p_markup || jsonb_build_object('NRORC', v_num))
    on conflict on constraint markup_pkey do update set dados = excluded.dados;
  end if;
  return query select v_num, v_ver;
end $$;
revoke execute on function public.salvar_orcamento(jsonb, jsonb, integer) from public, anon;
grant execute on function public.salvar_orcamento(jsonb, jsonb, integer) to authenticated;

-- Índices: data, e busca por trechos de texto (trigramas).
create index if not exists ix_orc_data on public.orcamentos (data_orc);
drop index if exists public.ix_orc_cliente;
create index if not exists ix_orc_trgm_cliente on public.orcamentos using gin (cliente extensions.gin_trgm_ops);
create index if not exists ix_orc_trgm_descricao on public.orcamentos using gin (descricao extensions.gin_trgm_ops);
create index if not exists ix_orc_trgm_referencia on public.orcamentos using gin (referencia extensions.gin_trgm_ops);
create index if not exists ix_orc_trgm_cliente_cod on public.orcamentos using gin (cliente_cod extensions.gin_trgm_ops);
create index if not exists ix_orc_trgm_cliente_dig on public.orcamentos using gin (cliente_dig extensions.gin_trgm_ops);
create index if not exists ix_orc_trgm_numero on public.orcamentos using gin (numero extensions.gin_trgm_ops);

-- ---------------------------------------------------------------
-- 3) Clientes: CNPJ só com números
-- ---------------------------------------------------------------
-- Corrige o zero a mais na frente (15 dígitos começando com 0) e grava todos formatados.
update public.clientes c
   set dados = jsonb_set(c.dados, '{C_CGC}', to_jsonb(public.formatar_cnpj(x.d)))
  from (select cod, case when length(d0) = 15 and d0 like '0%' then substr(d0, 2) else d0 end as d
          from (select cod, regexp_replace(coalesce(dados ->> 'C_CGC', ''), '\D', '', 'g') as d0 from public.clientes) s) x
 where x.cod = c.cod and length(x.d) in (11, 14)
   and c.dados ->> 'C_CGC' is distinct from public.formatar_cnpj(x.d);

alter table public.clientes add column if not exists cnpj text
  generated always as (regexp_replace(coalesce(dados ->> 'C_CGC', ''), '\D', '', 'g')) stored;
create index if not exists ix_cli_cnpj on public.clientes (cnpj);

create or replace function public.cliente_antes_de_gravar()
returns trigger language plpgsql set search_path = '' as $$
declare d text := regexp_replace(coalesce(new.dados ->> 'C_CGC', ''), '\D', '', 'g'); outro text;
begin
  new.cod := trim(new.cod);
  new.nome := trim(coalesce(new.dados ->> 'C_NOME', ''));
  if TG_OP = 'INSERT' or d is distinct from regexp_replace(coalesce(old.dados ->> 'C_CGC', ''), '\D', '', 'g') then
    if length(d) not in (11, 14) then
      raise exception 'Informe um CNPJ válido (14 números) ou CPF (11 números).';
    end if;
    select c.nome into outro from public.clientes c where c.cnpj = d and c.cod <> new.cod limit 1;
    if found then raise exception 'Este CNPJ já está cadastrado para %.', outro; end if;
    new.dados := jsonb_set(new.dados, '{C_CGC}', to_jsonb(public.formatar_cnpj(d)));
  end if;
  return new;
end $$;
drop trigger if exists cliente_antes_de_gravar on public.clientes;
create trigger cliente_antes_de_gravar before insert or update on public.clientes
  for each row execute function public.cliente_antes_de_gravar();

-- Busca de orçamentos (mesmo resultado de antes, agora usando os índices).
create or replace function public.buscar_orcamentos(texto text, limite integer default 300)
returns table (numero text, data text, referencia text, descricao text, cliente text,
               quantidade numeric, preco_unit numeric, total numeric)
language sql stable security invoker set search_path = '' as $$
  with t as (
    select trim(coalesce(texto, '')) as txt, regexp_replace(coalesce(texto, ''), '\D', '', 'g') as dig
  )
  select o.numero, o.data, o.referencia, o.descricao, o.cliente, o.quantidade, o.preco_unit, o.total
  from public.orcamentos o, t
  where t.txt = ''
     or o.numero ilike '%' || t.txt || '%'
     or o.cliente ilike '%' || t.txt || '%'
     or o.descricao ilike '%' || t.txt || '%'
     or o.referencia ilike '%' || t.txt || '%'
     or o.cliente_cod ilike '%' || t.txt || '%'
     or (length(t.dig) >= 6 and (
           o.cliente_dig like '%' || t.dig || '%'
           or exists (select 1 from public.clientes c
                      where c.cod = o.cliente_cod and c.cnpj like '%' || t.dig || '%')))
  order by o.numero_int desc nulls last
  limit least(greatest(coalesce(limite, 300), 1), 1000);
$$;
revoke execute on function public.buscar_orcamentos(text, integer) from anon, public;
grant execute on function public.buscar_orcamentos(text, integer) to authenticated;

-- Histórico também nos cadastros e na configuração.
do $$
declare t text;
begin
  foreach t in array array['materiais','vernizes','plasticos','clientes','config'] loop
    execute format('drop trigger if exists historico on public.%I', t);
    execute format('create trigger historico after update or delete on public.%I for each row execute function public.guardar_historico()', t);
  end loop;
end $$;

-- ---------------------------------------------------------------
-- 4) Permissões: preços e configurações só para administradores
-- ---------------------------------------------------------------
do $$
declare t text;
begin
  foreach t in array array['materiais','vernizes','plasticos'] loop
    execute format('drop policy if exists acesso_autorizado on public.%I', t);
    execute format('drop policy if exists leitura on public.%I', t);
    execute format('drop policy if exists inclui_admin on public.%I', t);
    execute format('drop policy if exists altera_admin on public.%I', t);
    execute format('drop policy if exists exclui_admin on public.%I', t);
    execute format('create policy leitura on public.%I for select to authenticated using (public.autorizado())', t);
    execute format('create policy inclui_admin on public.%I for insert to authenticated with check (public.eh_admin())', t);
    execute format('create policy altera_admin on public.%I for update to authenticated using (public.eh_admin()) with check (public.eh_admin())', t);
    execute format('create policy exclui_admin on public.%I for delete to authenticated using (public.eh_admin())', t);
  end loop;
end $$;

drop policy if exists acesso_autorizado on public.config;
drop policy if exists leitura on public.config;
drop policy if exists inclui_admin on public.config;
drop policy if exists altera_admin on public.config;
drop policy if exists exclui_admin on public.config;
-- A senha do mark-up não é mais lida pelo navegador de quem não é administrador.
create policy leitura on public.config for select to authenticated
  using (public.autorizado() and (chave <> 'senha_markup' or public.eh_admin()));
create policy inclui_admin on public.config for insert to authenticated with check (public.eh_admin());
create policy altera_admin on public.config for update to authenticated using (public.eh_admin()) with check (public.eh_admin());
create policy exclui_admin on public.config for delete to authenticated using (public.eh_admin());

-- Conferir a senha do mark-up no servidor (sem mandar a senha para o navegador).
create or replace function public.senha_markup_definida()
returns boolean language sql stable security definer set search_path = '' as $$
  select public.autorizado() and exists (
    select 1 from public.config c where c.chave = 'senha_markup' and trim(coalesce(c.valor #>> '{}', '')) <> '');
$$;
create or replace function public.conferir_senha_markup(p_senha text)
returns boolean language sql stable security definer set search_path = '' as $$
  select public.autorizado() and exists (
    select 1 from public.config c
    where c.chave = 'senha_markup'
      and trim(coalesce(c.valor #>> '{}', '')) <> ''
      and trim(coalesce(c.valor #>> '{}', '')) = trim(coalesce(p_senha, '')));
$$;
revoke execute on function public.senha_markup_definida() from public, anon;
revoke execute on function public.conferir_senha_markup(text) from public, anon;
grant execute on function public.senha_markup_definida() to authenticated;
grant execute on function public.conferir_senha_markup(text) to authenticated;

revoke execute on function public.data_br(text), public.num(jsonb), public.formatar_cnpj(text), public.email_atual() from public, anon;
grant execute on function public.data_br(text), public.num(jsonb), public.formatar_cnpj(text), public.email_atual() to authenticated;

commit;
