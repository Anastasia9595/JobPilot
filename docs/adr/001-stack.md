# ADR-001: Technik-Stack für JobPilot

**Status:** Accepted · **Datum:** 2026-12-23 · **Entscheiderin:** Anastasia

## Kontext
Mehrere Nutzer, mehrere Geräte (Handy, PC), zentrale Daten, Automatisierung über n8n.

## Entscheidung
- Flutter für Handy und Web (ein Code), kein Angular.
- Supabase (Auth, Postgres mit Row Level Security, Storage, Realtime) als zentrale Datenbank.
- n8n schreibt Stellen und Mails per Service-Key nach Supabase; Flutter spricht nur mit Supabase.
- Ein öffentliches Monorepo: `app/`, `supabase/`, `n8n/`, `docs/`.

## Folgen
- Einfacher: eine Codebasis, saubere Nutzertrennung.
- Schwerer: Flutter-Web-Eigenheiten (Ladezeit, Barrierefreiheit), Backups/Updates bei Self-Hosting.
- Offen: Supabase Cloud oder selbst gehostet (Start: Cloud), Lizenz (vorläufig MIT).
