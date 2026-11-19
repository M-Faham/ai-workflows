# Tailwind CSS standard

Applies to projects whose `project.md` lists `tailwind` under `standards`. The repo's own docs and the project's constitution win where they differ; raise any conflict instead of choosing silently.

1. **Canonical class names.** Use the form the Tailwind IntelliSense extension suggests as canonical for the project's Tailwind version, for example `inset-s-0` rather than `start-0`.
2. **Logical properties.** Use start/end utilities (`ms-*`, `me-*`, `ps-*`, `pe-*`, `inset-s-*`, `inset-e-*`, `border-s`, `rounded-s-*`, `text-start`) rather than left/right ones, so layouts work in both directions. Use left/right only for something that must not flip, and say why in a comment.
