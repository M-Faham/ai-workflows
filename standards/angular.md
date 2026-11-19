# Angular standard

Applies to projects whose `project.md` lists `angular` under `standards`. The repo's own docs and the project's constitution win where they differ; raise any conflict instead of choosing silently.

1. **No inline templates.** Every component has its own `.html` file and uses `templateUrl`, never `template:` in the `.ts`.
2. **`inject()` and lightweight constructors.** Dependencies use `inject()` field initializers. Constructors handle essential initialization only. When more is needed, call named methods (`this.loadItems(); this.resetOnRouteChange();`) rather than writing it inline. No business logic in constructors. A method called from the constructor still runs in the injection context, so `takeUntilDestroyed()` and `effect()` work there.
3. **Types in model files.** New interfaces, enums and type aliases go in `models/*.model.ts`, for example `order.model.ts` for an API contract and `order-view.model.ts` for UI types, never in components, helpers, services or constants, private ones included. Existing files are left alone unless asked.

## Secondary source

Angular's official best practices for AI tools (angular.dev → "Develop with AI"). Use it only where the rules above, the project constitution and the repo docs are silent. Known conflict: it prefers inline templates for small components; rule 1 wins.
