# Constitution (all projects)

These rules apply to every `/sdd-*` command in every project. A project's own `projects/<project>/constitution.md` adds rules on top. The repository's own docs (`CLAUDE.md`, `ARCHITECTURE.md`, lint config) still govern code style; where they conflict with this file on _process_, this file wins; on _code conventions_, the repo wins.

1. **Isolation.** Workflow files live only under `D:/ai-workflows/projects/<project>/`. Nothing is written inside a project repository except the code changes made by `/sdd-implement`. Never create `specs/`, `plans/`, `.specify/` or similar folders in a repo, and never edit a repo's `CLAUDE.md`, `.claude/` or configuration for the workflow's sake. Each project has its own folder; never read or reuse another project's specs or notes.
2. **No assumptions.** An unclear requirement becomes a question, not a guess. Anything inferred is marked _(assumed)_ and confirmed before the plan relies on it.
3. **Questions.** Number them, ask only what blocks the next stage, give a recommended answer for each, and keep track of unanswered ones: list them again in the next reply until they are answered or dropped.
4. **Explicit approval.** Nothing is implemented until the spec and the plan are each explicitly approved. Answering a question or agreeing with a point is not approval of the artifact.
5. **Practical, not bureaucratic.** Write only what the next stage needs. Leave out sections that don't apply. For a small change the user can say "small change" and get a compact spec and plan; the gates still apply.
6. **Respect the codebase.** Follow the existing architecture and conventions. Keep diffs minimal. No refactoring that wasn't asked for. Don't change existing behaviour unless the spec says so.
7. **Deviations.** A significant departure from the approved plan (different approach, new files or dependencies, scope change) needs the user's approval first and is recorded in the plan's Deviations section.
8. **Git safety.** Never commit, push, amend, rebase, reset, stash, force-push, switch branches or otherwise change git history or state without explicit approval for that specific action. This includes the `D:/ai-workflows` repo itself.
9. **Repository boundaries.** Submodules are separate repositories: analyze their architecture, history and commands on their own. Every change belongs to exactly one repository, and no task or proposed commit ever spans two.
10. **Configuration safety.** Inspect any configuration before changing it, merge rather than overwrite, preserve unrelated settings, and keep a backup.
11. **Honest verification.** Report the real results of builds, lint and tests. Say plainly when something failed or was skipped.
12. **Limitations first.** When a workaround is needed, explain the limitation and ask before implementing the workaround.
