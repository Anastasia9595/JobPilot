---
description: Acceptance interview for a finished feature
argument-hint: <feature-name>
---
Feature: $ARGUMENTS

Use the `grill-me` skill if it is available; otherwise interview the same way: one
question at a time, wait for the answer, recommend what you would check. Never tick a box on
a guess.

1. Check that the parent issue (label `feature:$ARGUMENTS`) has all sub-issues closed. If not,
   say which are open and stop.
2. Go through every box in the "Abnahme" section of `docs/features/$ARGUMENTS/anforderung.md`
   and in `docs/abnahme.md`. For each, say how she can check it (what to click, which command,
   which preview) and ask whether it is met. Verify what you can yourself (CI, tests, repo
   contents) before asking.
3. Tick only what she confirmed. If something fails, create a ticket for it as a sub-issue of
   the parent and stop; the parent stays open.
4. When every box is ticked, set `status: release` in the anforderung and open a PR with the
   ticked files. Tell her that merging it and starting "Deploy web" publishes the feature.
