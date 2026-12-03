-- Dadica – zajednička baza za TEST (Supabase, besplatan plan)
-- Pokreni u Supabase > SQL Editor > New query > Run.
-- Samo za izmišljene test podatke: svako ko ima link može da čita i menja ovu tabelu.

create table if not exists public.dadica_state (
  id         int primary key,
  data       jsonb not null,
  version    int  not null default 1,
  updated_at timestamptz not null default now()
);

alter table public.dadica_state enable row level security;

drop policy if exists "test citanje" on public.dadica_state;
drop policy if exists "test upis"    on public.dadica_state;
drop policy if exists "test izmena"  on public.dadica_state;

create policy "test citanje" on public.dadica_state
  for select to anon using (true);

create policy "test upis" on public.dadica_state
  for insert to anon with check (id = 1);

create policy "test izmena" on public.dadica_state
  for update to anon using (id = 1) with check (id = 1);
