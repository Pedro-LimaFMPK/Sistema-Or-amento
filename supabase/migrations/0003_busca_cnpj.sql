-- Busca de orçamentos também pelo CNPJ do cliente, com ou sem pontuação.
-- Funciona para orçamentos novos (CNPJ gravado no orçamento) e antigos (código do cliente → CNPJ do cadastro).
create or replace function public.buscar_orcamentos(texto text, limite integer default 300)
returns table (numero text, data text, referencia text, descricao text, cliente text,
               quantidade numeric, preco_unit numeric, total numeric)
language sql
stable
security invoker
set search_path = ''
as $$
  with t as (
    select coalesce(texto, '') as txt, regexp_replace(coalesce(texto, ''), '\D', '', 'g') as dig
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
           regexp_replace(coalesce(o.cliente_cod, ''), '\D', '', 'g') like '%' || t.dig || '%'
           or exists (select 1 from public.clientes c
                      where c.cod = o.cliente_cod
                        and regexp_replace(coalesce(c.dados ->> 'C_CGC', ''), '\D', '', 'g') like '%' || t.dig || '%')))
  order by o.numero_int desc nulls last
  limit least(greatest(coalesce(limite, 300), 1), 1000);
$$;

revoke execute on function public.buscar_orcamentos(text, integer) from anon, public;
grant execute on function public.buscar_orcamentos(text, integer) to authenticated;
