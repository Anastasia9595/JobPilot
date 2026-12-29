# Review instructions for JobPilot

Review pull requests in this repository with these priorities.

## Security (highest priority)
- Flag any secret, API key, password or token in code, config or tests. Only the Supabase `anon` key may be used in the app, and it must come from `--dart-define`, never from a committed file.
- The Supabase `service_role` key must never appear in `app/`. It is only for n8n.
- Flag personal documents (CV, certificates, PDFs) added to the repository.

## Database (`supabase/`)
- Every new table needs a `user_id` column, `enable row level security`, and policies using `(select auth.uid()) = user_id`.
- Schema changes must be new migration files; never edit a migration that is already on `main`.
- Check that policies cannot be bypassed (for example a foreign key to another user's row).

## Flutter app (`app/`)
- Follow ADR-002 (`docs/adr/002-app-architecture.md`): views -> view models -> repositories -> services. No direct Supabase calls from widgets or view models.
- State management is Riverpod. Do not introduce other state libraries.
- Prefer small widgets, `const` constructors, and handling loading, empty and error states.
- User-facing text is German. Code, comments, identifiers and commit messages are English.

## Process
- Commit messages are English, imperative, short ("Add jobs table").
- Keep pull requests small and focused on one change.
