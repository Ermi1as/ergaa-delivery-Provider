-- Run once in Supabase > SQL Editor to ensure anon read/write access on galmee_user_data
alter table public.galmee_user_data enable row level security;

drop policy if exists "ergaa anon all" on public.galmee_user_data;
create policy "ergaa anon all" on public.galmee_user_data
  for all to anon, authenticated using (true) with check (true);
