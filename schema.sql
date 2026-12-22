-- Christmas Game (OJ's Edition) — run once in Supabase SQL Editor.
-- Use a NEW Supabase project (or at least this new table) so it never touches the scrapbook.
create table if not exists public.game_state (
  id int primary key,
  state jsonb not null,
  updated_at timestamptz default now()
);

insert into public.game_state (id, state)
values (1, '{"phase":"lobby","settings":{"traitors":1,"creators":2,"hostPin":"2412"},"players":[],"assignments":[],"creatorTask":"","message":""}'::jsonb)
on conflict (id) do nothing;

alter table public.game_state enable row level security;

-- Party game: anyone with the link can read/write the single game row.
-- (Roles are secret by honour system, not by database security.)
drop policy if exists "game read" on public.game_state;
drop policy if exists "game write" on public.game_state;
create policy "game read"  on public.game_state for select using (true);
create policy "game write" on public.game_state for update using (true) with check (true);
