---
description: Write docs/features/<name>/anforderung.md together with Anastasia
argument-hint: <feature-name>
---
Feature: $ARGUMENTS

Use the `grill-me` skill if it is available; otherwise interview Anastasia one question at a time (why, who, scope, non-goals, data and
security, what "done" means) and read `docs/abnahme.md` and `docs/adr/` first so you do not
ask what is already decided. Then write `docs/features/$ARGUMENTS/anforderung.md` from
`docs/templates/anforderung.md` with `status: draft`. Acceptance items must be testable.
Public repo: no personal data. Do not create tickets or code; show the file and wait for approval.
