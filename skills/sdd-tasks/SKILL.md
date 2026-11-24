---
name: sdd-tasks
description: Break an approved plan into small, independently verifiable tasks with dependencies and verification steps in tasks.md.
argument-hint: "[feature]"
disable-model-invocation: true
---

# /sdd-tasks

`WF` = the workflow folder named in the "Spec-Driven Development (global)" section of the global CLAUDE.md (written by `install.ps1`; the path differs per machine). Arguments: **$ARGUMENTS**

1. Read `WF/constitution.md` and `WF/workflows/gates.md`. Follow `WF/workflows/resolve-project.md`. **Gate:** `plan_approved` is set.
2. Write `tasks.md` from `WF/templates/tasks.md`:
   - each task is one concern, small enough to finish and check in one go, and has a repo tag, the files involved and its own verify step;
   - a task never spans two repositories; group tasks by repository where the order allows, so commit boundaries stay clean;
   - dependencies as `(after Tn)`; mark tasks that can run in parallel with **P**;
   - order phases the way the plan builds up (for example contracts and models before the code that uses them).
3. Under Verification: build, lint and type-check items for each affected project and repository (commands from `project.md`), and one item per acceptance criterion.
4. Make sure every FR is covered by at least one task and every acceptance criterion by a verification item.
5. Set `status: tasks-ready`. Reply with the number of tasks, the phases, and the next step: `/sdd-analyze`.
