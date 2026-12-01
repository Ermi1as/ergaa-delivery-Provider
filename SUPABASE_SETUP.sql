-- Run once in Supabase > SQL Editor. Safe to re-run.
create table if not exists public.galmee_user_data (
  user_email text,
  payload    jsonb default '{}'::jsonb,
  updated_at timestamptz default now()
);
alter table public.galmee_user_data add column if not exists user_email text;
alter table public.galmee_user_data add column if not exists payload jsonb default '{}'::jsonb;
alter table public.galmee_user_data add column if not exists updated_at timestamptz default now();

-- one row per key (each ergaa_ord:<ID> must stay unique)
create unique index if not exists galmee_user_data_user_email_key
  on public.galmee_user_data (user_email);

-- let the browser apps (publishable/anon key) read and write rows
alter table public.galmee_user_data enable row level security;
drop policy if exists "ergaa anon all" on public.galmee_user_data;
create policy "ergaa anon all" on public.galmee_user_data
  for all to anon, authenticated using (true) with check (true);
