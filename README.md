# farbkiste

Farbverwaltung für unsere Warhammer-Farben: Bestand, Füllstand und Einkaufsliste.

**App:** https://kuroakemi.github.io/farbkiste/

## Aufbau

| Teil | Was es macht |
|---|---|
| `index.html` | Die ganze Webseite (Login, Farbliste, Einkaufsliste, Katalog-Vorschläge) |
| `sql/` | Datenbank-Befehle für Supabase, in der Reihenfolge der Nummern |
| `sql/07_tone_pro.sql` | Die neuen Warhammer-Tone-Pro-Farben (30 × 5 Töne), Farbcodes aus der offiziellen Farbtabelle ausgelesen |
| `tools/katalog_bauen.py` | Erzeugt `sql/03_katalog_daten.sql` aus den offenen Farb-Datensätzen |
| `.github/workflows/wecker.yml` | Schreibt täglich einen Zeitstempel in Supabase (`sql/10_wecker.sql`), damit das Gratis-Projekt nicht pausiert |

Die Daten liegen in Supabase und sind per Login und Row Level Security geschützt.

## Sicherungen

Die App sichert beim Öffnen einmal pro Tag automatisch (Tabelle `sicherungen`, die neuesten 30
automatischen bleiben erhalten). Über das Schild-Symbol oben rechts lässt sich jederzeit von Hand
sichern oder ein älterer Stand zurückholen; vor jedem Zurückholen wird der aktuelle Stand gesichert.
Lizenzen der Farbdaten: siehe [LIZENZEN.md](LIZENZEN.md).
