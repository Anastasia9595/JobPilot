# ADR-002: Flutter app architecture

**Status:** Accepted · **Date:** 2026-12-23 · **Decider:** Anastasia

## Context
The app runs on phone and web from one codebase. We want a structure that stays readable as pages are added.

## Decision
Follow the [Flutter app architecture case study](https://docs.flutter.dev/app-architecture/case-study) with **Riverpod** for state management.

- `lib/ui/<feature>/view_models` and `widgets`: UI layer, organised **by feature** (one screen and one view model per feature). View models are Riverpod notifiers.
- `lib/ui/core`: shared widgets and themes.
- `lib/data/repositories`, `services`, `model`: data layer, organised **by type**. Repositories are the single source of truth and are exposed through Riverpod providers. Only services talk to Supabase.
- `lib/domain/models`: app data types shared by UI and data layers.
- `lib/config`, `lib/routing` (go_router), `lib/utils`.
- Tests mirror `lib/` in `app/test/`. Fakes and mocks live in `app/testing/`.

## Rules
- Views never call Supabase directly; they use a view model.
- View models use repositories, never services.
- Repositories use services, never the Supabase client directly.
- The Supabase `anon` key is passed via `--dart-define`, never committed.

## Consequences
- Easier: testing (fakes for repositories), replacing the backend, and reviewing changes layer by layer.
- Harder: slightly more files per feature than a flat structure.
