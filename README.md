# Wyjazdy grupowe

Statyczne tablice organizacyjne grupowych wyjazdów, publikowane przez GitHub Pages.

- `index.html` — lista wyjazdów
- `moldawia-2027/index.html` — Mołdawia, 25–28 lutego 2027
- `supabase-wyjazdy.sql` — opcjonalne osobne tabele deklaracji w Supabase
  (osobny projekt; nie rusza bazy getagris)

Nowy wyjazd: dodaj katalog `<nazwa-rok>/index.html` i dopisz link na stronie głównej.

Deklaracje na stronie Mołdawii idą formularzem Formspree do organizatorów
(zamknięte odpowiedzi, wymagane imię i nazwisko) — nie localStorage.
Po uruchomieniu `supabase-wyjazdy.sql` w osobnym projekcie Supabase można
przepiąć formularz na wspólną bazę z wynikami widocznymi na stronie.
