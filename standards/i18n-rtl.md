# Localization and RTL standard

Applies to projects whose `project.md` lists `i18n-rtl` under `standards`. The languages are the ones the project lists under `languages`. The repo's own docs and the project's constitution win where they differ; raise any conflict instead of choosing silently.

1. **Every language, every string.** Every new user-facing string gets a translation key in each of the project's languages, in the same change. No hard-coded user-facing text in templates or code.
2. **RTL-ready layout.** When any of the project's languages is right-to-left, new layout uses logical start/end properties, never left/right (see the `tailwind` standard for the utilities).
3. **Check both directions.** For a feature with UI, `/sdd-verify` includes a check of the changed screens in a right-to-left language, as a manual step for the user when it can't be automated.
