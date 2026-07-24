-- GraceJ Class Manager: Supabase 초기 설정
create extension if not exists pgcrypto;

create table if not exists public.class_manager_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.class_manager_state enable row level security;

drop policy if exists "Users can read own class manager state" on public.class_manager_state;
create policy "Users can read own class manager state"
on public.class_manager_state
for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert own class manager state" on public.class_manager_state;
create policy "Users can insert own class manager state"
on public.class_manager_state
for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update own class manager state" on public.class_manager_state;
create policy "Users can update own class manager state"
on public.class_manager_state
for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

revoke all on public.class_manager_state from anon;
grant select, insert, update on public.class_manager_state to authenticated;
