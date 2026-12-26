-- Tabel
create table if not exists public.photos (
  id          bigint generated always as identity primary key,
  title       text not null,
  description text,
  image_url   text not null,
  image_path  text not null,
  created_at  timestamptz not null default now()
);

grant select, insert, update, delete on public.photos to anon, authenticated;

-- RLS (aplikasi tanpa login, akses dibuka untuk anon)
alter table public.photos enable row level security;

drop policy if exists "photos_select" on public.photos;
create policy "photos_select" on public.photos
  for select to anon, authenticated using (true);

drop policy if exists "photos_insert" on public.photos;
create policy "photos_insert" on public.photos
  for insert to anon, authenticated with check (true);

drop policy if exists "photos_update" on public.photos;
create policy "photos_update" on public.photos
  for update to anon, authenticated using (true) with check (true);

drop policy if exists "photos_delete" on public.photos;
create policy "photos_delete" on public.photos
  for delete to anon, authenticated using (true);

-- Realtime
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'photos'
  ) then
    alter publication supabase_realtime add table public.photos;
  end if;
end $$;

-- Bucket
insert into storage.buckets (id, name, public)
values ('photos', 'photos', true)
on conflict (id) do update set public = true;

drop policy if exists "photos_files_select" on storage.objects;
create policy "photos_files_select" on storage.objects
  for select to anon, authenticated using (bucket_id = 'photos');

drop policy if exists "photos_files_insert" on storage.objects;
create policy "photos_files_insert" on storage.objects
  for insert to anon, authenticated with check (bucket_id = 'photos');

drop policy if exists "photos_files_update" on storage.objects;
create policy "photos_files_update" on storage.objects
  for update to anon, authenticated
  using (bucket_id = 'photos') with check (bucket_id = 'photos');

drop policy if exists "photos_files_delete" on storage.objects;
create policy "photos_files_delete" on storage.objects
  for delete to anon, authenticated using (bucket_id = 'photos');