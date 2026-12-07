-- ============================================================
-- Personal website tables (run once in Supabase → SQL Editor)
-- Safe to run inside the UPgrade project: every name starts with "site_"
-- and nothing here touches UPgrade's tables.
-- ============================================================

create table if not exists public.site_profile (
  id          int primary key default 1 check (id = 1),
  data        jsonb not null default '{}'::jsonb,
  updated_at  timestamptz not null default now()
);

create table if not exists public.site_items (
  id          text primary key default gen_random_uuid()::text,
  section     text not null,
  title       text not null,
  people      text,
  org         text,
  location    text,
  when_text   text,
  sort_date   date,
  details     text,
  url         text,
  status      text,
  show_site   boolean not null default true,
  show_cv     boolean not null default true,
  featured    boolean not null default false,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

-- Only this Google account can edit. Change the email here if needed.
create or replace function public.site_is_admin()
returns boolean
language sql stable
set search_path = ''
as $$
  select coalesce(lower(auth.jwt() ->> 'email'), '') = 'jcmesias@up.edu.ph'
$$;

alter table public.site_profile enable row level security;
alter table public.site_items   enable row level security;

drop policy if exists "site_profile: anyone can read" on public.site_profile;
drop policy if exists "site_profile: admin can write" on public.site_profile;
drop policy if exists "site_items: anyone can read visible" on public.site_items;
drop policy if exists "site_items: admin can insert" on public.site_items;
drop policy if exists "site_items: admin can update" on public.site_items;
drop policy if exists "site_items: admin can delete" on public.site_items;

create policy "site_profile: anyone can read" on public.site_profile
  for select using (true);
create policy "site_profile: admin can write" on public.site_profile
  for all to authenticated using (public.site_is_admin()) with check (public.site_is_admin());

-- Hidden entries (Site and CV both off) are visible only to you
create policy "site_items: anyone can read visible" on public.site_items
  for select using (show_site or show_cv or public.site_is_admin());
create policy "site_items: admin can insert" on public.site_items
  for insert to authenticated with check (public.site_is_admin());
create policy "site_items: admin can update" on public.site_items
  for update to authenticated using (public.site_is_admin()) with check (public.site_is_admin());
create policy "site_items: admin can delete" on public.site_items
  for delete to authenticated using (public.site_is_admin());

grant select on public.site_profile, public.site_items to anon, authenticated;
grant insert, update, delete on public.site_profile, public.site_items to authenticated;
