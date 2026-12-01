-- Crie o usuário em Authentication > Users e substitua o e-mail abaixo.
-- O Supabase Auth guarda e verifica a senha; esta tabela guarda permissões.
begin;
create table if not exists public.site (
  id int primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz default now()
);
alter table public.site enable row level security;
create table if not exists public.site_admins (
  user_id uuid primary key references auth.users(id) on delete cascade
);
alter table public.site_admins enable row level security;
revoke all on public.site_admins from anon, authenticated;
grant select on public.site_admins to authenticated;
drop policy if exists "admins: consultar propria permissao" on public.site_admins;
create policy "admins: consultar propria permissao" on public.site_admins
  for select to authenticated using (user_id = (select auth.uid()));
do $$
declare admin_id uuid;
begin
  select id into admin_id from auth.users where lower(email) = lower('TROQUE_PELO_EMAIL_DO_ADMIN');
  if admin_id is null then
    raise exception 'Usuário não encontrado. Crie-o em Authentication > Users e substitua o e-mail no SQL.';
  end if;
  insert into public.site_admins (user_id) values (admin_id) on conflict do nothing;
end $$;
grant select on public.site to anon, authenticated;
grant insert, update on public.site to authenticated;
drop policy if exists "site: leitura publica" on public.site;
create policy "site: leitura publica" on public.site for select to anon, authenticated using (true);
drop policy if exists "site: admin insere" on public.site;
create policy "site: admin insere" on public.site for insert to authenticated
  with check (exists (select 1 from public.site_admins where user_id = (select auth.uid())));
drop policy if exists "site: admin atualiza" on public.site;
create policy "site: admin atualiza" on public.site for update to authenticated
  using (exists (select 1 from public.site_admins where user_id = (select auth.uid())))
  with check (exists (select 1 from public.site_admins where user_id = (select auth.uid())));
insert into storage.buckets (id, name, public, file_size_limit)
values ('galeria', 'galeria', true, 52428800) on conflict (id) do nothing;
drop policy if exists "galeria: leitura publica" on storage.objects;
create policy "galeria: leitura publica" on storage.objects for select to anon, authenticated using (bucket_id = 'galeria');
drop policy if exists "galeria: admin envia" on storage.objects;
create policy "galeria: admin envia" on storage.objects for insert to authenticated
  with check (bucket_id = 'galeria' and exists (select 1 from public.site_admins where user_id = (select auth.uid())));
drop policy if exists "galeria: admin remove" on storage.objects;
create policy "galeria: admin remove" on storage.objects for delete to authenticated
  using (bucket_id = 'galeria' and exists (select 1 from public.site_admins where user_id = (select auth.uid())));
commit;
