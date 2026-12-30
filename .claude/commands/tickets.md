---
description: Turn an approved anforderung.md into a feature ticket with small sub-issues
argument-hint: <feature-name>
---
Feature: $ARGUMENTS

Read `docs/features/$ARGUMENTS/anforderung.md`. Propose a numbered list of small tickets
(one reviewable PR each, each with Ziel, checkable Kriterien and dependencies) and wait for
approval. Then, with `gh api repos/Anastasia9595/JobPilot/...`:
1. Create the label `feature:$ARGUMENTS` if missing.
2. Create one parent issue `[$ARGUMENTS] <title>` with that label. Body: Ziel from the
   anforderung and a link to the file. No task list; the sub-issues are the list.
3. Create each small ticket as an issue (ticket form fields, same label, title like
   `[$ARGUMENTS 1/5] ...`) and attach it to the parent:
   `gh api -X POST repos/Anastasia9595/JobPilot/issues/<parent>/sub_issues -F sub_issue_id=<id>`
   where `<id>` is the numeric `id` of the created issue, not its number.
4. Set `status: in-progress` in the anforderung and open a small PR for that change.
When the last sub-issue is closed, the workflow `feature-ready` labels the parent
`ready-for-abnahme` and comments. No personal data in issues (public repo).
