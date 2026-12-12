-- Run this in Supabase SQL Editor.
create table if not exists public.world_saves (
  user_id uuid not null references auth.users(id) on delete cascade,
  world_id text not null,
  world_name text not null,
  world_data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, world_id)
);

alter table public.world_saves enable row level security;

create policy "Users can read their own worlds"
  on public.world_saves for select
  using (auth.uid() = user_id);

create policy "Users can insert their own worlds"
  on public.world_saves for insert
  with check (auth.uid() = user_id);

create policy "Users can update their own worlds"
  on public.world_saves for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "Users can delete their own worlds"
  on public.world_saves for delete
  using (auth.uid() = user_id);
