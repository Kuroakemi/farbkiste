-- SCHRITT 11: Export für die nächtliche Sicherung ausserhalb von Supabase
-- Das private Repository "sicherungen" ruft diese Funktion jede Nacht auf.
-- Sie liefert alle eigenen Daten als ein Paket, aber NUR mit dem geheimen Schlüssel.
-- Hier steht nur der "Fingerabdruck" (SHA-256) des Schlüssels, nicht der Schlüssel selbst.
-- Die Funktion kann nur lesen, nichts ändern oder löschen.

create or replace function public.export_sicherung(p_schluessel text)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
begin
  if p_schluessel is null
     or encode(sha256(convert_to(p_schluessel, 'UTF8')), 'hex')
        <> 'd0524900e0e41cc334c775ddb708a11aaa3de807a756d104861c3e740082beac' then
    raise exception 'Kein Zugriff' using errcode = '42501';
  end if;

  return jsonb_build_object(
    'farben',   (select coalesce(jsonb_agg(to_jsonb(t) order by t.id), '[]') from farben t),
    'armeen',   (select coalesce(jsonb_agg(to_jsonb(t) order by t.id), '[]') from armeen t),
    'rezepte',  (select coalesce(jsonb_agg(to_jsonb(t) order by t.id), '[]') from rezepte t),
    'schritte', (select coalesce(jsonb_agg(to_jsonb(t) order by t.id), '[]') from schritte t)
  );
end;
$$;

revoke execute on function public.export_sicherung(text) from public;
grant execute on function public.export_sicherung(text) to anon, authenticated;
