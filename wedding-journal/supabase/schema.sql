-- Vaishnavi & Manoj Wedding Journal — run in Supabase SQL Editor.
-- Replace REPLACE_WITH_ADMIN_EMAIL with the exact administrator email first.
create extension if not exists pgcrypto;

create table if not exists public.memories (
  id uuid primary key default gen_random_uuid(),
  author_name text not null check (char_length(author_name) between 1 and 70),
  message text not null check (char_length(message) between 1 and 1200),
  photo_url text,
  approved boolean not null default false,
  featured boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.memories add column if not exists featured boolean not null default false;
alter table public.memories enable row level security;

create or replace function public.is_wedding_admin()
returns boolean language sql stable as $$
  select coalesce(auth.jwt() ->> 'email', '') = 'REPLACE_WITH_ADMIN_EMAIL';
$$;

drop policy if exists "Anyone can read approved memories" on public.memories;
drop policy if exists "Anyone can submit a memory" on public.memories;
drop policy if exists "Admin can read every memory" on public.memories;
drop policy if exists "Admin can update memories" on public.memories;
drop policy if exists "Admin can delete memories" on public.memories;
create policy "Anyone can read approved memories" on public.memories for select to anon, authenticated using (approved = true);
create policy "Anyone can submit a memory" on public.memories for insert to anon, authenticated with check (approved = false and featured = false);
create policy "Admin can read every memory" on public.memories for select to authenticated using (public.is_wedding_admin());
create policy "Admin can update memories" on public.memories for update to authenticated using (public.is_wedding_admin()) with check (public.is_wedding_admin());
create policy "Admin can delete memories" on public.memories for delete to authenticated using (public.is_wedding_admin());

create table if not exists public.timeline_events (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) between 1 and 100),
  description text not null check (char_length(description) between 1 and 1000),
  event_date date,
  image_url text,
  sort_order integer not null default 0,
  published boolean not null default true,
  created_at timestamptz not null default now()
);
alter table public.timeline_events enable row level security;
drop policy if exists "Anyone can read published timeline" on public.timeline_events;
drop policy if exists "Admin can read all timeline events" on public.timeline_events;
drop policy if exists "Admin can insert timeline events" on public.timeline_events;
drop policy if exists "Admin can update timeline events" on public.timeline_events;
drop policy if exists "Admin can delete timeline events" on public.timeline_events;
create policy "Anyone can read published timeline" on public.timeline_events for select to anon, authenticated using (published = true);
create policy "Admin can read all timeline events" on public.timeline_events for select to authenticated using (public.is_wedding_admin());
create policy "Admin can insert timeline events" on public.timeline_events for insert to authenticated with check (public.is_wedding_admin());
create policy "Admin can update timeline events" on public.timeline_events for update to authenticated using (public.is_wedding_admin()) with check (public.is_wedding_admin());
create policy "Admin can delete timeline events" on public.timeline_events for delete to authenticated using (public.is_wedding_admin());

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('wedding-photos', 'wedding-photos', true, 8388608, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set public = true, file_size_limit = 8388608, allowed_mime_types = array['image/jpeg','image/png','image/webp'];
drop policy if exists "Guests can upload wedding photos" on storage.objects;
drop policy if exists "Anyone can view wedding photos" on storage.objects;
create policy "Guests can upload wedding photos" on storage.objects for insert to anon, authenticated with check (bucket_id = 'wedding-photos');
create policy "Anyone can view wedding photos" on storage.objects for select to anon, authenticated using (bucket_id = 'wedding-photos');
