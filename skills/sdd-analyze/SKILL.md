---
name: sdd-analyze
description: Cross-check a feature's spec, plan and tasks for consistency, coverage and architectural problems before implementation. Read-only apart from recording findings.
argument-hint: "[feature]"
disable-model-invocation: true
---

# /sdd-analyze

`WF` = the workflow folder named in the "Spec-Driven Development (global)" section of the global CLAUDE.md (written by `install.ps1`; the path differs per machine). Arguments: **$ARGUMENTS**

1. Read `WF/constitution.md` and `WF/workflows/gates.md`. Follow `WF/workflows/resolve-project.md`. **Gate:** `tasks.md` exists. Read the spec, plan, tasks and research.
2. Check:
   - **coverage:** every FR has a task; every acceptance criterion has a verification item;
   - **consistency:** terms, names and numbers match across the three files; the plan implements the spec and nothing more; the tasks implement the plan;
   - **open items:** unanswered questions, unconfirmed assumptions;
   - **architecture:** the plan fits the repo's patterns; files and APIs it names actually exist (check the repo); risks have a mitigation;
   - **constitutions and standards:** the plan's Constitution check is filled in, honest (compare it with the plan and tasks) and has no unjustified exceptions;
   - **tasks:** none too large, none spanning repositories, dependencies in a valid order.
3. Rate each finding **critical** (blocks implementation), **major** or **minor**, with the command that fixes it (`/sdd-clarify`, `/sdd-plan` or `/sdd-tasks`).
4. If there are findings, write them under `## Analysis (YYYY-MM-DD)` in `tasks.md`; otherwise write one line saying the analysis is clean. Don't change the spec, plan or tasks yourself; offer to.
5. Set `analysis` to `clean`, `minor` or `blocked` with today's date. No critical findings → `status: analyzed`, next step `/sdd-implement`. Critical findings → `status: blocked`.
