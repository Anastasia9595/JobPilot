# JobPilot

Bewerbungs-App: Stellenvorschläge, Bewerbungs-Board, Unterlagen, Interview-Training.

## Aufbau
- `app/` Flutter-App (Handy und Web)
- `supabase/` Datenbank-Migrationen und Regeln (Supabase CLI)
- `n8n/` exportierte Workflows (JSON, ohne Zugangsdaten)
- `docs/` Konzept (`docs/concept/`) und Architekturentscheidungen (`docs/adr/`)
- `.github/` CI, PR-Vorlage, Review-Regeln für Copilot

## Architektur
Flutter spricht nur mit Supabase. n8n sammelt Stellen und Mails und schreibt in dieselbe Datenbank.
Jede Tabelle hat `user_id`, Row Level Security trennt die Nutzer.

## Sicherheit
Keine Schlüssel im Repo. Siehe `.env.example`. Der Service-Key gehört nur in n8n.

## Datenbank lokal prüfen
```
supabase start
supabase db reset   # spielt alle Migrationen ein
```

## App-Architektur
Ordnerstruktur und Schichten: siehe `docs/adr/002-app-architecture.md` (Flutter-Architektur mit Riverpod).

## Sicherheit in der CI
`.github/workflows/security.yml` prüft bei jedem PR: Secret-Scan (gitleaks, Regeln in `.gitleaks.toml`), keine Erwähnung von `service_role` in `app/` und bekannte Lücken in Abhängigkeiten (osv-scanner).
