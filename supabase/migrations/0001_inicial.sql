-- Sistema de Orçamentos: estrutura do banco (Supabase / Postgres)
-- Rode este arquivo inteiro no Supabase: SQL Editor → New query → colar → Run.

-- ---------------------------------------------------------------
-- Quem pode usar o sistema: só os e-mails cadastrados aqui.
-- ---------------------------------------------------------------
create table if not exists public.usuarios (
  email text primary key,
  nome text,
  criado_em timestamptz not null default now()
);

create or replace function public.autorizado()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.usuarios u
    where lower(u.email) = lower(coalesce(auth.jwt() ->> 'email', ''))
  );
$$;

-- ---------------------------------------------------------------
-- Tabelas (o registro completo fica em "dados", com os mesmos nomes
-- de campo do sistema antigo: A02, A04, A13...)
-- ---------------------------------------------------------------
create table if not exists public.orcamentos (
  numero text primary key,
  numero_int integer generated always as (
    case when numero ~ '^[0-9]+$' then numero::integer end
  ) stored,
  cliente_cod text,
  cliente text,
  referencia text,
  descricao text,
  data text,
  quantidade numeric,
  preco_unit numeric,
  total numeric,
  dados jsonb not null,
  atualizado_em timestamptz,
  atualizado_por text
);
create index if not exists ix_orc_numero_int on public.orcamentos (numero_int);
create index if not exists ix_orc_cliente on public.orcamentos (cliente);

create table if not exists public.markup (
  numero text primary key,
  dados jsonb not null
);
create table if not exists public.materiais (cod text primary key, dados jsonb not null);
create table if not exists public.vernizes  (cod text primary key, dados jsonb not null);
create table if not exists public.plasticos (cod text primary key, dados jsonb not null);
create table if not exists public.clientes  (cod text primary key, nome text, dados jsonb not null);
create index if not exists ix_cli_nome on public.clientes (nome);
create table if not exists public.config (chave text primary key, valor jsonb);

-- ---------------------------------------------------------------
-- Segurança: só usuários logados E autorizados leem/gravam.
-- ---------------------------------------------------------------
do $$
declare t text;
begin
  foreach t in array array['orcamentos','markup','materiais','vernizes','plasticos','clientes','config'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('revoke all on public.%I from anon', t);
    execute format('grant select, insert, update, delete on public.%I to authenticated', t);
    execute format('grant all on public.%I to service_role', t);
    execute format('drop policy if exists acesso_autorizado on public.%I', t);
    execute format(
      'create policy acesso_autorizado on public.%I for all to authenticated using (public.autorizado()) with check (public.autorizado())', t);
  end loop;
end $$;

alter table public.usuarios enable row level security;
revoke all on public.usuarios from anon;
grant select on public.usuarios to authenticated;
grant all on public.usuarios to service_role;
drop policy if exists ve_a_si_mesmo on public.usuarios;
create policy ve_a_si_mesmo on public.usuarios for select to authenticated
  using (lower(email) = lower(coalesce(auth.jwt() ->> 'email', '')));

-- ---------------------------------------------------------------
-- Funções usadas pela tela
-- ---------------------------------------------------------------
create or replace function public.proximo_numero()
returns text
language sql
stable
security invoker
set search_path = ''
as $$
  select lpad((coalesce(max(numero_int), 0) + 1)::text, 5, '0') from public.orcamentos;
$$;

create or replace function public.buscar_orcamentos(texto text, limite integer default 300)
returns table (numero text, data text, referencia text, descricao text, cliente text,
               quantidade numeric, preco_unit numeric, total numeric)
language sql
stable
security invoker
set search_path = ''
as $$
  select o.numero, o.data, o.referencia, o.descricao, o.cliente, o.quantidade, o.preco_unit, o.total
  from public.orcamentos o
  where coalesce(texto, '') = ''
     or o.numero ilike '%' || texto || '%'
     or o.cliente ilike '%' || texto || '%'
     or o.descricao ilike '%' || texto || '%'
     or o.referencia ilike '%' || texto || '%'
     or o.cliente_cod ilike '%' || texto || '%'
  order by o.numero_int desc nulls last
  limit least(greatest(coalesce(limite, 300), 1), 1000);
$$;

revoke execute on function public.proximo_numero() from anon, public;
revoke execute on function public.buscar_orcamentos(text, integer) from anon, public;
grant execute on function public.proximo_numero() to authenticated;
grant execute on function public.buscar_orcamentos(text, integer) to authenticated;
grant execute on function public.autorizado() to authenticated;

-- ---------------------------------------------------------------
-- Depois de rodar: cadastre quem pode entrar, por exemplo
--   insert into public.usuarios (email, nome) values ('alguem@empresa.com.br', 'Nome');
-- ---------------------------------------------------------------
