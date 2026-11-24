# AI workflows: Spec-Driven Development for Claude Code

A Spec Kit–style workflow (specify → clarify → plan → tasks → analyze → implement → verify) that works from any repository and leaves nothing in it. Every spec, plan and task list lives here, under `projects/<project>/`.

## Install

```powershell
pwsh <this folder>\install.ps1            # junction the skills (edits apply immediately)
pwsh <this folder>\install.ps1 -Mode Copy # fallback: copy them; re-run after edits
```

It is safe to re-run. It links `skills/sdd-*` into `~/.claude/skills`, merges two permission rules and an additional directory into `~/.claude/settings.json` (with a backup), and writes the block from `global/CLAUDE.md` into `~/.claude/CLAUDE.md` between markers (with a backup).

## Use

Open any repository in Claude Code, then:

| Step | Command | Result |
| ---- | ------- | ------ |
| once per repo | `/sdd-init [name]` | `projects/<name>/project.md`, a proposed constitution, registry entry |
| 1 | `/sdd-specify <idea>` | `features/NNN-slug/spec.md` and blocking questions |
| 2 | `/sdd-clarify [answers]` | answers recorded; asks you to approve the spec |
| 3 | `/sdd-plan` | `plan.md` (and `research.md` if needed); asks you to approve the plan |
| 4 | `/sdd-tasks` | `tasks.md` |
| 5 | `/sdd-analyze` | consistency check; blocks on critical issues |
| 6 | `/sdd-implement [T3 T4 \| next]` | code changes in the repo, tasks ticked; no commits |
| 7 | `/sdd-verify` | build/lint/tests, acceptance criteria, report, proposed commits per repo |
| any time | `/sdd-status [feature]` | features, stages and the next step; use it to resume |

Say "small change" when specifying to get a compact spec and plan. Approvals are explicit: say "approve the spec", "plan approved", or "go".

## Layout

```
constitution.md        rules for every project
standards/             rules per technology or concern (angular, tailwind, i18n-rtl);
                       each project lists the ones it uses in project.md
workflows/             steps shared by the commands (project resolution, gates)
templates/             spec, plan, tasks, research, project, constitution
skills/sdd-*/          the commands
global/CLAUDE.md       the global instruction block install.ps1 maintains
projects/              LOCAL ONLY: its own git repo with no remote, ignored here
projects/registry.json repo root + remote → project name
projects/<name>/
  project.md           stack, commands, repositories, quirks
  constitution.md      this project's rules (proposed → approved)
  notes/               notes that span features
  features/NNN-slug/   spec.md, plan.md, tasks.md, research.md
```

## Rule layers

From general to specific: `constitution.md` (process, every project) → `standards/*.md` (per technology, for the projects that list them) → `projects/<name>/constitution.md` (one project) → the repo's own docs. For code conventions the more specific layer wins; on process the global constitution wins; any conflict is raised, never resolved silently.

## How a repo is matched to a project

The git root of the working directory (moving up to the parent repo from inside a submodule) is looked up in `projects/registry.json` by `origin` URL, then by path, so a moved or re-cloned repo, or the same repo on another machine, still matches. The active feature is the one you name, else the one recorded for the current branch, else the only one in progress; otherwise you're asked.

## Two repositories

- **This repository** (published): the commands, templates, shared steps, constitution and installer. Nothing project-specific.
- **`projects/`** (local only): a separate git repository with no remote, ignored by this one. Specs, plans and project notes, which may be confidential, never leave the machine. On a fresh clone, create it with `git init projects`.

## Limitations

- Specs aren't in the project's repo: pull-request reviewers and teammates don't see them, and they aren't part of the project's history. The local `projects/` repo keeps their history instead, and has no backup beyond this machine.
- Specs don't follow branch switches. Each feature records its branches, and the commands warn on a mismatch.
- No path is hard-coded: `install.ps1` writes this machine's workflow folder into `~/.claude/CLAUDE.md`, and the commands read it from there. Run `install.ps1` once on each device. The registry matches repos by remote URL, so differing repo paths between devices are fine.
- The repository's own `CLAUDE.md` still loads and wins on code conventions; the workflow governs process only.
