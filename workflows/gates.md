# Stages and gates

The feature's stage lives in `spec.md` frontmatter as `status`:

`draft` → `spec-approved` → `plan-approved` → `tasks-ready` → `analyzed` → `implementing` → `verified` → `done`

Side states: `blocked` (analysis found critical issues), `paused` (set by the user).

| Command          | Requires                                  | Leaves the feature at                                    |
| ---------------- | ----------------------------------------- | -------------------------------------------------------- |
| `/sdd-specify`   | registered project                        | `draft`                                                  |
| `/sdd-clarify`   | `spec.md`                                 | `draft`, or `spec-approved` on explicit approval         |
| `/sdd-plan`      | `spec-approved`                           | `spec-approved`, or `plan-approved` on explicit approval |
| `/sdd-tasks`     | `plan-approved`                           | `tasks-ready`                                            |
| `/sdd-analyze`   | `tasks.md`                                | `analyzed`, or `blocked` if critical issues remain       |
| `/sdd-implement` | `analyzed` or `implementing` (not `blocked`) | `implementing`                                        |
| `/sdd-verify`    | at least one task done                    | `verified`, or `done` when the user confirms             |

## Rules

- **Approval is explicit** and names the artifact: "approve the spec", "plan approved", "go". Answering questions is not approval. Record the date in `spec_approved` / `plan_approved`.
- **A missing gate stops the command.** Say which gate is missing and which command satisfies it. The user may explicitly override ("skip analyze"); record the override in the spec's Decision log. Never skip a gate silently.
- **Changes after approval.**
  - A change to requirements or acceptance criteria after spec approval: set `status: draft`, clear `spec_approved` and `plan_approved`, and tell the user the plan needs re-approval.
  - A change to the approach after plan approval: clear `plan_approved` and re-run `/sdd-tasks` and `/sdd-analyze` after re-approval.
  - Wording fixes and typos reset nothing.
- **`analysis`** in the frontmatter records the last analyze result: `clean`, `minor` or `blocked`, with the date. Any edit to spec, plan or tasks after that makes it stale; `/sdd-implement` warns and offers to re-run `/sdd-analyze`.
- **Commits.** No stage commits anything. `/sdd-verify` proposes commit groups per repository; each commit runs only after explicit approval of that commit.
- **`updated`** in the frontmatter is set to today on every write.
