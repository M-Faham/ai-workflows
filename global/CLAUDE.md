# Spec-Driven Development (global)

- The SDD workflow lives in `{{WF}}` and is run with the `/sdd-*` commands. Every project's SDD files (specs, plans, tasks, research, notes) live only under `{{WF}}/projects/<project>/`.
- Never create `specs/`, `plans/`, `tasks/`, `.specify/` or other workflow files inside a project repository, and never edit a project's `CLAUDE.md`, `.claude/` or configuration for the workflow.
- Never commit, push or change git history, in any repository including `{{WF}}`, without explicit approval for that action.
