---
name: sdd-status
description: Show the Spec-Driven Development features of the current project, their stage and the next step - the entry point for resuming work in a new session.
argument-hint: "[feature]"
disable-model-invocation: true
---

# /sdd-status

`WF` = the workflow folder named in the "Spec-Driven Development (global)" section of the global CLAUDE.md (written by `install.ps1`; the path differs per machine). Arguments: **$ARGUMENTS**. Read-only.

1. Follow `WF/workflows/resolve-project.md` §1–2. If the repo isn't registered, list the registered projects from `WF/projects/registry.json` and suggest `/sdd-init`.
2. **No feature given:** a table of every feature in `WF/projects/<name>/features/`: number, title, status, tasks done/total, recorded branch(es), last updated. Mark the one matching the current branch.
3. **A feature given, or exactly one active:** its status and which gates have passed, open questions, the next unchecked tasks, the last analysis and verification results, and the exact command to run next.
4. Warn if the current branch doesn't match the one recorded, or if the project constitution is still `proposed`.
