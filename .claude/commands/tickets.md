---
description: Turn an approved anforderung.md into small GitHub issues
argument-hint: <feature-name>
---
Feature: $ARGUMENTS

Read `docs/features/$ARGUMENTS/anforderung.md`. Propose a numbered list of small tickets
(one reviewable PR each, each with Ziel, checkable Kriterien and dependencies) and wait for
approval. Then create them with `gh api repos/Anastasia9595/JobPilot/issues` using the
ticket form fields, label `feature:$ARGUMENTS` (create the label if missing), and a title
like `[$ARGUMENTS 1/5] ...`. Set the anforderung `status: in-progress`. No personal data in issues.
