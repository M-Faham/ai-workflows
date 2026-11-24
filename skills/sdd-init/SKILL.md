---
name: sdd-init
description: Register the current repository as a Spec-Driven Development project (stored under the workflow folder, nothing in the repo), or refresh its project.md.
argument-hint: "[project-name]"
disable-model-invocation: true
---

# /sdd-init

Register this repository so the other `/sdd-*` commands can find it. `WF` = the workflow folder named in the "Spec-Driven Development (global)" section of the global CLAUDE.md (written by `install.ps1`; the path differs per machine). Nothing is written inside the repository.

1. Read `WF/constitution.md`. Follow `WF/workflows/resolve-project.md` §1. In §2 a missing match is expected; if the repo **is** already registered, show its entry and ask whether to refresh `project.md` (and stop if not).
2. **Name:** `$ARGUMENTS` if given, else the root folder's name in kebab-case. If the name belongs to a different root and remote, ask for another. Confirm the name before writing anything.
3. **Discover, read-only**, for the root repository:
   - package manager and lockfile; frameworks and their versions; workspace layout (apps, libs, packages);
   - build, lint, type-check, test and format commands. Check that each exists (scripts, targets, `--help`); never guess flags. If there is no test runner, say so;
   - the repo's own docs: README, ARCHITECTURE, CLAUDE.md, AGENTS.md, CONTRIBUTING, ADRs;
   - line endings and formatting (`.gitattributes`, `.editorconfig`, prettier config), CI config, git hooks;
   - branch naming from `git branch -a` and `git log --oneline -20`.
4. **For each submodule, separately:** its remote, tracked branch, layout, commands, docs and recent history (`git -C <sub> log --oneline -15`). Also how the parent records pointer bumps (scripts, docs).
5. **Standards and languages:** list `WF/standards/`, propose the ones that match the detected stack, and detect the UI languages (translation files, i18n config). Confirm both with the user.
6. Write `WF/projects/<name>/project.md` from `WF/templates/project.md`, including `standards` and `languages`. Record facts and link to the repo's docs instead of copying them. Add anything learned that isn't written down (quirks, workarounds) under Known quirks.
7. If `WF/projects/<name>/constitution.md` doesn't exist, draft it from `WF/templates/constitution.md` with `status: proposed`:
   - include only rules the user has actually stated (in this conversation or in their saved memory/instructions) that are specific to this project, each with its source;
   - a stated rule that would apply to other projects too: propose adding it to a standard (or a new standard) instead;
   - list any rules you'd suggest separately, marked as suggestions;
   - present it and ask for review. Set `status: approved` and the date only on explicit approval.
8. Add or update the entry in `WF/projects/registry.json`, keeping every other entry:
   `{ "name", "root", "remote", "submodules": [{ "path", "remote", "branch" }], "registered" }`.
9. Report the files written, anything uncertain, and the next step: `/sdd-specify <idea>`.
