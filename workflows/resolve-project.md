# Resolve the project and the feature

Every `/sdd-*` command starts here.

**Where WF is.** `WF` is the workflow folder on this machine. Take it from the "Spec-Driven Development (global)" section of the global `CLAUDE.md`, where `install.ps1` writes the real path. Never assume a fixed drive or path. If that section is missing or the folder doesn't exist, stop and tell the user to run `install.ps1` from the workflow folder.

## 1. Repository

1. Run `git rev-parse --show-toplevel` in the current working directory.
   - Not a git repository: the root is the working directory. The project is identified by path only. Tell the user that branch, remote and history checks are unavailable.
2. Run `git rev-parse --show-superproject-working-tree`. If it prints a path, the working directory is inside a submodule: the **project root** is that superproject, and the submodule is the **current repo**. Otherwise the root is both.
3. Read `git -C <root> remote get-url origin` (may be empty) and the current branch of the root and of the current repo (`git -C <repo> branch --show-current`).
4. List submodules with `git -C <root> submodule status`. Treat each one as its own repository with its own remote, branch, history and commands.

## 2. Project

1. Read `WF/projects/registry.json`. Compare paths case-insensitively with forward slashes.
2. Match an entry by `remote` first (works on any machine); if none matches, by `root` (repos with no remote).
   - Matched by remote but the root differs (another machine, repo moved or re-cloned, or a worktree): that's normal. Use the entry, update its `root` to this machine's path, and say so in one line. A worktree on a different branch is the same project.
3. No match: stop and tell the user to run `/sdd-init`. (`/sdd-init` itself continues.)
4. From here on, read and write only inside `WF/projects/<name>/`.

## 3. Context

Load, in this order:

1. `WF/constitution.md`: always binding.
2. `WF/projects/<name>/project.md`: stack, commands, repositories, quirks, and the `standards` and `languages` lists.
3. `WF/standards/<standard>.md` for each name in `standards`. A listed standard with no file: say so and continue.
4. `WF/projects/<name>/constitution.md`:
   - `status: approved` → binding.
   - `status: proposed` → apply it as guidance, say in one line that it isn't approved yet.
5. The repository's own `CLAUDE.md` / `AGENTS.md` load automatically.

For code conventions the more specific layer wins (standards → project constitution → repo docs); on process the global constitution wins. Raise any conflict between layers instead of resolving it silently.

## 4. Feature

Skip for `/sdd-init` and `/sdd-specify` (which creates one).

Features are folders `WF/projects/<name>/features/NNN-slug/`. Choose:

1. the feature named in the arguments (number, slug, or an unambiguous part of either);
2. else the feature whose `spec.md` frontmatter `branches` lists the current branch for the current repo;
3. else the only feature whose status isn't `done` or `paused`;
4. else list the candidates (number, title, status) and ask.

Say in one line which feature you picked. If the current branch differs from the one recorded for that repo, warn and ask whether to continue on this branch and record it.
