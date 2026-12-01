-- Tabela com o conteúdo do site
create table if not exists public.site (
  id int primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz default now()
);

alter table public.site enable row level security;

drop policy if exists "site: leitura publica" on public.site;
create policy "site: leitura publica" on public.site
  for select using (true);

drop policy if exists "site: admin insere" on public.site;
create policy "site: admin insere" on public.site
  for insert to authenticated with check (true);

drop policy if exists "site: admin atualiza" on public.site;
create policy "site: admin atualiza" on public.site
  for update to authenticated using (true) with check (true);

-- Pasta pública para fotos e vídeos
insert into storage.buckets (id, name, public, file_size_limit)
values ('galeria', 'galeria', true, 52428800)
on conflict (id) do nothing;

drop policy if exists "galeria: leitura publica" on storage.objects;
create policy "galeria: leitura publica" on storage.objects
  for select using (bucket_id = 'galeria');

drop policy if exists "galeria: admin envia" on storage.objects;
create policy "galeria: admin envia" on storage.objects
  for insert to authenticated with check (bucket_id = 'galeria');

drop policy if exists "galeria: admin remove" on storage.objects;
create policy "galeria: admin remove" on storage.objects
  for delete to authenticated using (bucket_id = 'galeria');
