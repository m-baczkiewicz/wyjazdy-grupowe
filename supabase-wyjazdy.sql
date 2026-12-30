-- Wyjazdy grupowe — osobne tabele deklaracji (NIE rusza tabel getagris).
-- Uruchom w OSOBNYM projekcie Supabase (zalecane) albo w istniejącym:
-- Dashboard -> SQL Editor -> wklej -> Run.
-- Po uruchomieniu strona może czytać/pisać deklaracje przez REST
-- z kluczem publishable/anon; wyniki będą widoczne dla całej grupy.

create table if not exists public.wyjazdy_deklaracje (
  id bigint generated always as identity primary key,
  wyjazd text not null,                 -- np. 'moldawia-2027'
  imie_i_nazwisko text not null,
  nocleg text check (nocleg in ('z_nami','osobno')),
  winnica boolean,
  naddniestrze boolean,
  glos_na_nocleg text,
  dokupuje_bilet boolean not null default false,
  uwagi text,
  updated_at timestamptz not null default now(),
  unique (wyjazd, imie_i_nazwisko)
);

alter table public.wyjazdy_deklaracje enable row level security;

-- Publiczna tablica grupowa: każdy z linkiem czyta i zapisuje deklaracje.
-- (To świadomy model zaufania jak w formularzu — bez kont użytkowników.)
drop policy if exists wyjazdy_select on public.wyjazdy_deklaracje;
create policy wyjazdy_select on public.wyjazdy_deklaracje
  for select to anon, authenticated using (true);

drop policy if exists wyjazdy_insert on public.wyjazdy_deklaracje;
create policy wyjazdy_insert on public.wyjazdy_deklaracje
  for insert to anon, authenticated with check (true);

drop policy if exists wyjazdy_update on public.wyjazdy_deklaracje;
create policy wyjazdy_update on public.wyjazdy_deklaracje
  for update to anon, authenticated using (true) with check (true);

grant select, insert, update on public.wyjazdy_deklaracje to anon, authenticated;
grant usage, select on sequence public.wyjazdy_deklaracje_id_seq to anon, authenticated;
