-- Run once in Supabase: SQL Editor > New query > Run.
create table if not exists winners (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 20),
  created_at timestamptz not null default now()
);
alter table winners enable row level security;
create policy "anyone can read winners" on winners for select using (true);
-- shortcut: anyone with the public key can add a winner; add auth or an Edge Function after the event.
create policy "anyone can add a winner" on winners for insert with check (true);
