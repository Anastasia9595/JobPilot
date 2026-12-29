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

## Clean code (flag violations in every pull request)
- No hard-coded colours, spacings, radii, font sizes or icon sizes: use `AppColors`, `AppSpacing`, `AppRadius`, `AppTextStyles`, `AppIconSize`. Icons only through `AppIcon` with Material Design Icons.
- Names say what a thing is or does; no abbreviations, no single-letter names outside tiny loops. One responsibility per class and per function; split functions that need a comment to explain their sections.
- No commented-out code, dead code, `print`, or leftover TODOs without an issue.
- No magic numbers or strings repeated in several places; give them a named constant.
- Every `Future` is awaited or deliberately wrapped in `unawaited(...)`. Handle errors where the user can see them; never swallow exceptions silently.
- New logic needs tests (view models with fake repositories, widgets with `pumpWidget`). Flag untested branches.
- Do not add dependencies without a reason in the pull request description.
- Do not add new pages or widgets that are not part of the agreed plan.

## Process
- Commit messages are English, imperative, short ("Add jobs table").
- Keep pull requests small and focused on one change.
