-- Arc journal: run this once in Supabase (SQL Editor > New query > paste > Run).
-- One row per day per person. Row level security means each logged-in
-- account can only read and change its own rows.

create table if not exists public.days (
  user_id    uuid not null references auth.users (id) on delete cascade,
  day        text not null check (day ~ '^\d{4}-\d{2}-\d{2}$'),
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, day)
);

alter table public.days enable row level security;

-- Logged-in accounts may use the table (the policy below still limits them to their own rows).
-- Logged-out visitors (anon) get nothing.
grant select, insert, update, delete on table public.days to authenticated;

drop policy if exists "Own days only" on public.days;
create policy "Own days only" on public.days
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
