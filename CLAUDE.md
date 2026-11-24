# Working on the SDD workflow itself

This repository holds a global Spec-Driven Development workflow for Claude Code. It loads when Claude runs with the workflow folder as its working directory, i.e. when you're editing the workflow, not when it's being used from a project.

- `constitution.md` is binding for every project. Keep it short; each rule must change behaviour.
- `standards/*.md` hold rules that apply to every project using a technology or concern. Keep them generic: no project names, hosts or work examples. Add a file only when there's a real rule for it.
- `skills/sdd-*/SKILL.md` are the commands. Keep them thin: shared steps belong in `workflows/`, document shapes in `templates/`. Reference those files instead of repeating them.
- `global/CLAUDE.md` is the source of the block `install.ps1` writes into `~/.claude/CLAUDE.md`. Re-run `install.ps1` after changing it (and after adding a skill, or after editing one when installed with `-Mode Copy`).
- `projects/<name>/` holds one project's data. Don't change a project's files unless the task is about that project, and never copy content between projects.
- Never commit, push or rewrite history here without explicit approval.
