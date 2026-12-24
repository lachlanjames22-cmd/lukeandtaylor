-- Letters log: run once in Supabase > SQL Editor
create table if not exists public.letter_opens (
  id bigint generated always as identity primary key,
  page text,
  event text,
  device text,
  at timestamptz default now()
);
alter table public.letter_opens enable row level security;

-- anyone opening a letter can add a line, nobody can read or change it...
drop policy if exists "letters can log" on public.letter_opens;
create policy "letters can log" on public.letter_opens for insert to anon, authenticated with check (true);

-- ...except Luke
drop policy if exists "only luke reads" on public.letter_opens;
create policy "only luke reads" on public.letter_opens for select to authenticated
  using ((auth.jwt()->>'email') = 'luke@lukeandtaylor.net');
