-- SCHRITT 10: Robusterer Wecker
-- Statt nur zu lesen, schreibt der Wecker jetzt bei jedem Lauf einen Zeitstempel.
-- So zählt Supabase das Projekt sicher als "aktiv" und pausiert es nicht.

-- Eine Tabelle mit genau einer Zeile: wann der Wecker zuletzt lief und wie oft
create table if not exists public.herzschlag (
  id int primary key default 1 check (id = 1),
  zuletzt timestamptz not null default now(),
  anzahl bigint not null default 0
);
insert into public.herzschlag (id) values (1) on conflict (id) do nothing;

-- Niemand darf die Tabelle direkt lesen oder ändern (RLS ohne Regeln = gesperrt)
alter table public.herzschlag enable row level security;

-- Die einzige erlaubte Aktion: den Zeitstempel auffrischen.
-- "security definer" heisst: die Funktion darf das, obwohl die Tabelle gesperrt ist.
-- Mehr als diesen Zeitstempel kann man damit nicht verändern.
create or replace function public.wecker()
returns timestamptz
language sql
security definer
set search_path = public
as $$
  update herzschlag set zuletzt = now(), anzahl = anzahl + 1 where id = 1 returning zuletzt;
$$;

revoke execute on function public.wecker() from public;
grant execute on function public.wecker() to anon, authenticated;

-- Gleich einmal ausführen (zeigt die aktuelle Zeit an)
select public.wecker();
