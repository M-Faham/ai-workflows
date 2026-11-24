---
name: sdd-verify
description: Run builds, lint, type checks and tests for a feature, check every acceptance criterion, write the verification report and propose per-repository commits.
argument-hint: "[feature]"
disable-model-invocation: true
---

# /sdd-verify

`WF` = the workflow folder named in the "Spec-Driven Development (global)" section of the global CLAUDE.md (written by `install.ps1`; the path differs per machine). Arguments: **$ARGUMENTS**

1. Read `WF/constitution.md` and `WF/workflows/gates.md`. Follow `WF/workflows/resolve-project.md`. Read the spec, plan and tasks. **Gate:** at least one task is done.
2. For each affected project and repository, run the build, lint, type-check and test commands from `project.md`. On failure, show the real error output.
3. Go through every acceptance criterion and record how it was checked: a command, code inspection, or a manual step the user has to do (give the exact steps). Tick the items under Verification.
4. Write `## Verification report (YYYY-MM-DD)` in `tasks.md`: tasks done and remaining, results per acceptance criterion, deviations from the plan, known issues, manual checks for the user.
5. Propose commits, one group per repository, in the order `plan.md` gives: the files and a suggested message for each. Don't commit; each commit runs only after the user explicitly approves it.
6. Everything passed → `status: verified`. Set `status: done` only when the user confirms the feature is finished.
