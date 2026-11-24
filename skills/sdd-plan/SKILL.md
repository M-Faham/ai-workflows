---
name: sdd-plan
description: Analyze the project's architecture for an approved spec and write plan.md - approach, affected areas, alternatives, risks, verification and commit boundaries.
argument-hint: "[feature] [notes]"
disable-model-invocation: true
---

# /sdd-plan

`WF` = the workflow folder named in the "Spec-Driven Development (global)" section of the global CLAUDE.md (written by `install.ps1`; the path differs per machine). Arguments: **$ARGUMENTS**

1. Read `WF/constitution.md` and `WF/workflows/gates.md`. Follow `WF/workflows/resolve-project.md`. **Gate:** `status: spec-approved` or later with `spec_approved` set.
2. **Analyze each repository on its own** (the root, and every submodule the feature touches):
   - the repo docs listed in `project.md`;
   - the relevant modules, components, services, APIs and models; what can be reused;
   - the recent history of the affected paths (`git -C <repo> log --oneline -10 -- <path>`) for conventions and in-flight work;
   - who else depends on code you'd change (other apps, shared libraries).
3. If the plan depends on something you had to look up, record it in `research.md` from `WF/templates/research.md`. Otherwise don't create it.
4. Write `plan.md` from `WF/templates/plan.md`:
   - map every FR to where it is handled;
   - alternatives only for real decisions, with a verdict;
   - risks and breaking changes, including effects on shared code;
   - verification strategy using the commands in `project.md`;
   - commit boundaries: one group per repository, in the order the project's process requires.
5. Fill the plan's Constitution check against the global constitution, the project's standards and the project constitution. Every exception needs a justification; call out each one in your reply.
6. Reply with a short summary, the key decisions with your recommendation, and numbered questions. Ask for plan approval. On explicit approval set `status: plan-approved` and `plan_approved` to today. Next step: `/sdd-tasks`.
