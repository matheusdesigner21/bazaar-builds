-- Execute no SQL Editor do Supabase.
create table if not exists public.builds (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  hero text not null,
  image_url text not null,
  tags text[] not null default '{}',
  author text not null default 'Jogador da comunidade',
  likes integer not null default 0,
  comments integer not null default 0,
  created_at timestamptz not null default now()
);
create index if not exists builds_created_at_idx on public.builds (created_at desc);
create index if not exists builds_hero_idx on public.builds (hero);
create index if not exists builds_tags_idx on public.builds using gin (tags);
alter table public.builds enable row level security;
create policy "Builds visíveis para todos" on public.builds for select using (true);
create policy "Envio público temporário para MVP" on public.builds for insert with check (true);
insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('build-screenshots','build-screenshots',true,10485760,array['image/png','image/jpeg','image/webp'])
on conflict (id) do nothing;
create policy "Prints públicos" on storage.objects for select using (bucket_id = 'build-screenshots');
create policy "Upload público temporário para MVP" on storage.objects for insert with check (bucket_id = 'build-screenshots');
