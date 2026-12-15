-- Run this in Supabase Dashboard > SQL Editor.
create table if not exists public.life_os_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.life_os_data enable row level security;
create policy "Users can read their own Life OS data"
  on public.life_os_data for select to authenticated
  using (auth.uid() = user_id);
create policy "Users can insert their own Life OS data"
  on public.life_os_data for insert to authenticated
  with check (auth.uid() = user_id);
create policy "Users can update their own Life OS data"
  on public.life_os_data for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
