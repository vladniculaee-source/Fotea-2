-- Rulează acest script o singură dată în Supabase > SQL Editor > New query.
-- Stochează întregul profil Fotea într-un singur rând privat per utilizator.

create table if not exists public.fotea_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.fotea_state enable row level security;

drop policy if exists "Fotea user can read own state" on public.fotea_state;
create policy "Fotea user can read own state"
on public.fotea_state for select
to authenticated
using ((select auth.uid()) = user_id);

drop policy if exists "Fotea user can insert own state" on public.fotea_state;
create policy "Fotea user can insert own state"
on public.fotea_state for insert
to authenticated
with check ((select auth.uid()) = user_id);

drop policy if exists "Fotea user can update own state" on public.fotea_state;
create policy "Fotea user can update own state"
on public.fotea_state for update
to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

grant select, insert, update on public.fotea_state to authenticated;
