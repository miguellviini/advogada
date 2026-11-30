-- Cole tudo isto no Supabase: SQL Editor > New query > Run

-- 1) Tabela com o conteúdo do site
create table if not exists public.site (
  id int primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz default now()
);
alter table public.site enable row level security;

create policy "site: leitura publica" on public.site
  for select using (true);
create policy "site: admin insere" on public.site
  for insert to authenticated with check (true);
create policy "site: admin atualiza" on public.site
  for update to authenticated using (true) with check (true);

-- 2) Pasta pública para fotos e vídeos da galeria (até 50 MB cada)
insert into storage.buckets (id, name, public, file_size_limit)
values ('galeria', 'galeria', true, 52428800)
on conflict (id) do nothing;

create policy "galeria: leitura publica" on storage.objects
  for select using (bucket_id = 'galeria');
create policy "galeria: admin envia" on storage.objects
  for insert to authenticated with check (bucket_id = 'galeria');
create policy "galeria: admin remove" on storage.objects
  for delete to authenticated using (bucket_id = 'galeria');
