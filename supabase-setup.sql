-- Chris Class: private cloud data per authenticated user
-- In Supabase: SQL Editor -> New query -> paste this file -> Run

create table if not exists public.user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.user_data enable row level security;

-- A signed-in user may read only their own row.
create policy "Users can read their own Chris Class data"
  on public.user_data for select
  to authenticated
  using (auth.uid() = user_id);

-- A signed-in user may create only a row belonging to themselves.
create policy "Users can create their own Chris Class data"
  on public.user_data for insert
  to authenticated
  with check (auth.uid() = user_id);

-- A signed-in user may update only their own row.
create policy "Users can update their own Chris Class data"
  on public.user_data for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update on public.user_data to authenticated;
