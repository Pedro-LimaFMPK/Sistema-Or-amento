-- Gestão de usuários: administrador, ativo/inativo e leitura da lista pelos administradores.
-- Rode depois do 0001_inicial.sql (SQL Editor → New query → colar → Run).
-- Criar, alterar e excluir usuários é feito pela função do servidor (api/usuarios.js),
-- que usa a chave secreta; o navegador só lê.

alter table public.usuarios add column if not exists admin boolean not null default false;
alter table public.usuarios add column if not exists ativo boolean not null default true;
alter table public.usuarios add column if not exists atualizado_em timestamptz not null default now();

-- E-mails sempre em minúsculas (é assim que o login do Supabase os guarda).
update public.usuarios set email = lower(email) where email <> lower(email);

-- Só entra quem está na lista E ativo.
create or replace function public.autorizado()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.usuarios u
    where u.email = lower(coalesce(auth.jwt() ->> 'email', ''))
      and u.ativo
  );
$$;

create or replace function public.eh_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.usuarios u
    where u.email = lower(coalesce(auth.jwt() ->> 'email', ''))
      and u.ativo and u.admin
  );
$$;

revoke all on function public.eh_admin() from public, anon;
grant execute on function public.eh_admin() to authenticated;

-- Cada um vê a própria linha; administradores veem todas.
drop policy if exists ve_a_si_mesmo on public.usuarios;
drop policy if exists le_usuarios on public.usuarios;
create policy le_usuarios on public.usuarios
  for select to authenticated
  using (email = lower(coalesce(auth.jwt() ->> 'email', '')) or public.eh_admin());

-- Primeiro administrador (troque pelo seu e-mail e rode uma vez):
-- update public.usuarios set admin = true where email = 'seu.email@empresa.com.br';
