-- Run once in Supabase > SQL Editor to set up the table, columns, index, and RLS policy
create table if not exists public."ergaa-delivery_user_data" (
  email        text,
  user_email   text,
  user_profile jsonb default '{}'::jsonb,
  records      jsonb default '[]'::jsonb,
  events       jsonb default '[]'::jsonb,
  settings     jsonb default '{}'::jsonb,
  payload      jsonb default '{}'::jsonb,
  updated_at   timestamptz default now()
);

alter table public."ergaa-delivery_user_data" add column if not exists email text;
alter table public."ergaa-delivery_user_data" add column if not exists user_email text;
alter table public."ergaa-delivery_user_data" add column if not exists user_profile jsonb default '{}'::jsonb;
alter table public."ergaa-delivery_user_data" add column if not exists records jsonb default '[]'::jsonb;
alter table public."ergaa-delivery_user_data" add column if not exists events jsonb default '[]'::jsonb;
alter table public."ergaa-delivery_user_data" add column if not exists settings jsonb default '{}'::jsonb;
alter table public."ergaa-delivery_user_data" add column if not exists payload jsonb default '{}'::jsonb;
alter table public."ergaa-delivery_user_data" add column if not exists updated_at timestamptz default now();

create unique index if not exists "ergaa_delivery_user_data_email_key"
  on public."ergaa-delivery_user_data" (email);

create unique index if not exists "ergaa_delivery_user_data_user_email_key"
  on public."ergaa-delivery_user_data" (user_email);

alter table public."ergaa-delivery_user_data" enable row level security;

drop policy if exists "ergaa anon all" on public."ergaa-delivery_user_data";
create policy "ergaa anon all" on public."ergaa-delivery_user_data"
  for all to anon, authenticated using (true) with check (true);

-- Speeds up the incremental order polling used by v63+ (safe to run more than once)
create index if not exists "ergaa_delivery_user_data_updated_at_idx"
  on public."ergaa-delivery_user_data" (updated_at desc);
