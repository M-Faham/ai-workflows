---
name: sdd-clarify
description: Review a feature's spec for ambiguities, conflicts and gaps, record the answers, and ask for spec approval.
argument-hint: "[feature] [answers]"
disable-model-invocation: true
---

# /sdd-clarify

`WF` = the workflow folder named in the "Spec-Driven Development (global)" section of the global CLAUDE.md (written by `install.ps1`; the path differs per machine). Arguments: **$ARGUMENTS**

1. Read `WF/constitution.md` and `WF/workflows/gates.md`. Follow `WF/workflows/resolve-project.md` (all sections). Read `spec.md`.
2. **Record answers** the user gave (in the arguments or the conversation): add them under Clarifications with today's date, update the affected requirements and acceptance criteria, and remove them from Open questions. Turn confirmed assumptions into _(confirmed date)_.
3. **Review** the spec for:
   - vague terms ("fast", "simple", "same as before") with no measurable meaning;
   - requirements that conflict with each other or with the codebase (does that API, field or screen actually exist? check);
   - FRs with no acceptance criterion; acceptance criteria that can't be tested;
   - missing edge cases and non-functional requirements that matter here;
   - scope creep and unstated assumptions.
4. Ask numbered questions only for what blocks planning, each with your recommended answer. Repeat any earlier questions still unanswered.
5. If nothing blocking remains, show the final summary and ask for spec approval. On explicit approval set `status: spec-approved` and `spec_approved` to today. Next step: `/sdd-plan`.
6. Apply the "changes after approval" rule in `gates.md` if the spec was already approved.
