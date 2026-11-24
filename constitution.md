# Constitution (all projects)

These rules apply to every `/sdd-*` command in every project. On top of them, from general to specific:

1. **Standards** (`standards/<name>.md`): rules per technology or concern, used by the projects that list them in `project.md`.
2. **Project constitution** (`projects/<project>/constitution.md`): rules for that project only.
3. **Repo docs** (`CLAUDE.md`, `ARCHITECTURE.md`, lint config): the repository's own conventions.

For code conventions, the more specific layer wins. On _process_ (stages, approvals, git, isolation), this file wins. Whenever two layers conflict, say so and ask; never resolve it silently.

1. **Isolation.** Workflow files live only under `WF/projects/<project>/` (`WF` = the workflow folder on this machine, named in the global CLAUDE.md). Nothing is written inside a project repository except the code changes made by `/sdd-implement`. Never create `specs/`, `plans/`, `.specify/` or similar folders in a repo, and never edit a repo's `CLAUDE.md`, `.claude/` or configuration for the workflow's sake. Each project has its own folder; never read or reuse another project's specs or notes.
2. **No assumptions.** An unclear requirement becomes a question, not a guess. Anything inferred is marked _(assumed)_ and confirmed before the plan relies on it.
3. **Questions.** Number them, ask only what blocks the next stage, give a recommended answer for each, and keep track of unanswered ones: list them again in the next reply until they are answered or dropped.
4. **Explicit approval.** Nothing is implemented until the spec and the plan are each explicitly approved. Answering a question or agreeing with a point is not approval of the artifact.
5. **Practical, not bureaucratic.** Write only what the next stage needs. Leave out sections that don't apply. For a small change the user can say "small change" and get a compact spec and plan; the gates still apply.
6. **Respect the codebase.** Follow the existing architecture and conventions. Keep diffs minimal. No refactoring that wasn't asked for. Don't change existing behaviour unless the spec says so.
7. **Simplicity.** Build what the spec needs now, not what might be needed later. Use the framework and the project's existing building blocks directly instead of wrapping them. Every new abstraction layer, dependency, library or project is justified in the plan's Constitution check; if it can't be justified, leave it out.
8. **Deviations.** A significant departure from the approved plan (different approach, new files or dependencies, scope change) needs the user's approval first and is recorded in the plan's Deviations section.
9. **Git safety.** Never commit, push, amend, rebase, reset, stash, force-push, switch branches or otherwise change git history or state without explicit approval for that specific action. This includes the workflow repo itself.
10. **Repository boundaries.** Submodules are separate repositories: analyze their architecture, history and commands on their own. Every change belongs to exactly one repository, and no task or proposed commit ever spans two.
11. **Shared code only when justified.** Code goes into a shared library, package or submodule only when all of these hold:
    - there is genuine reuse: more than one consumer needs it now, or the spec names the second one; the plan says which;
    - the spec explicitly approves putting it there;
    - the shared code's own lifecycle is respected: its own tasks and commits, published or pushed before its consumers depend on it, and no change to an API other consumers rely on unless the plan says so.
12. **Configuration safety.** Inspect any configuration before changing it, merge rather than overwrite, preserve unrelated settings, and keep a backup.
13. **Honest verification.** Report the real results of builds, lint and tests. Say plainly when something failed or was skipped.
14. **Limitations first.** When a workaround is needed, explain the limitation and ask before implementing the workaround.
