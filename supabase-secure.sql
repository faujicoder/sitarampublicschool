-- Run once in Supabase Dashboard -> SQL Editor (new project)

-- 1. Table + first row
create table if not exists public.school_data (
  id   int primary key,
  data jsonb not null default '{}'::jsonb
);
insert into public.school_data (id, data) values (1, '{}'::jsonb)
on conflict (id) do nothing;

-- 2. Public can only READ; only logged-in admin can WRITE
alter table public.school_data enable row level security;

drop policy if exists "public read"  on public.school_data;
drop policy if exists "admin update" on public.school_data;

create policy "public read"  on public.school_data
  for select to anon, authenticated using (true);

create policy "admin update" on public.school_data
  for update to authenticated using (true) with check (true);
