---
name: sdd-implement
description: Implement the next tasks of an approved, analyzed Spec-Driven Development feature, incrementally and without commits.
argument-hint: "[feature] [task ids | next]"
disable-model-invocation: true
---

# /sdd-implement

`WF` = the workflow folder named in the "Spec-Driven Development (global)" section of the global CLAUDE.md (written by `install.ps1`; the path differs per machine). Arguments: **$ARGUMENTS**

1. Read `WF/constitution.md` and `WF/workflows/gates.md`. Follow `WF/workflows/resolve-project.md`. Read the spec, plan and tasks.
2. **Gate:** `spec_approved` and `plan_approved` are set, and `status` is `analyzed` or `implementing`. If the analysis is stale (any of the files changed after it), warn and offer to re-run `/sdd-analyze`.
3. Run `git status --short` in each repository the tasks touch. Leave unrelated uncommitted changes alone, and mention them.
4. **Pick tasks:** the IDs given, else the next unchecked tasks whose dependencies are done. Work in small batches (one task or a few related ones), then report.
5. For each task:
   - mark it `[~]`;
   - implement it as planned, following both constitutions and the repo's conventions; minimal diff, no refactoring that wasn't planned, no change to existing behaviour beyond the spec;
   - run its verify step;
   - mark it `[x]`, adding a short note only if something is worth knowing later.
6. **Deviations:** if the plan turns out wrong or incomplete (a different approach, a new file or dependency, a scope change), stop, explain, and ask. Once approved, record it in the plan's Deviations section with the date.
7. Never commit, push, stash, reset, switch branches or run the project's submodule bump/push scripts.
8. Set `status: implementing`. Report the tasks done, the verify results, and the next tasks. When all tasks are done, the next step is `/sdd-verify`.
