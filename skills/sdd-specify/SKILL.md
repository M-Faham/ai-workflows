---
name: sdd-specify
description: Start a new Spec-Driven Development feature - turn an idea into spec.md with requirements, acceptance criteria and edge cases.
argument-hint: "<feature description>"
disable-model-invocation: true
---

# /sdd-specify

`WF` = the workflow folder named in the "Spec-Driven Development (global)" section of the global CLAUDE.md (written by `install.ps1`; the path differs per machine). Feature idea: **$ARGUMENTS**

1. Read `WF/constitution.md` and `WF/workflows/gates.md`. Follow `WF/workflows/resolve-project.md` §1–3. If the feature idea above is empty, ask what the feature is and stop.
2. Read enough of the codebase (read-only) to ask informed questions: which area, what exists, what the user's words map to. This is not the plan.
3. Create `WF/projects/<name>/features/NNN-slug/spec.md` from `WF/templates/spec.md`:
   - `NNN` = highest existing number + 1, three digits; `slug` = two to four words, kebab-case;
   - frontmatter: `status: draft`, `created`/`updated` today, the repos you expect it to touch, and the current branch of each.
4. Write the spec:
   - requirements the user stated, as numbered FRs/NFRs;
   - anything you inferred is marked _(assumed)_ and also listed under Open questions; don't decide it yourself;
   - testable acceptance criteria, each referencing its FR;
   - edge cases (empty, error, loading, permissions, large data, concurrency, i18n/RTL, where relevant) and out of scope;
   - no implementation design, apart from constraints the user gave;
   - leave out sections that don't apply. A "small change" gets a compact spec.
5. Reply with the path, a summary in three to six lines, and the blocking questions, numbered, most important first, each with your recommended answer. Next step: answer them and run `/sdd-clarify`.
