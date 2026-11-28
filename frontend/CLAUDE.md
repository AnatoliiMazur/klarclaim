# Frontend rules (loaded when working in frontend/)

Stack: Angular 22.3.x (TypeScript pinned to 6.0.x — Angular 22 requires >=6.0 <6.1), standalone, signals, zoneless, OnPush, Angular CDK/Material + own CSS design tokens, Transloco (DE/EN, de-CH formatting), angular-auth-oidc-client, Vitest (Angular default unit runner), Playwright + @axe-core/playwright.

## Folders
`src/app/core` (auth, generated API client, error interceptor, i18n) · `src/app/ui` (small UI kit) · `src/app/claims-policyholder` · `src/app/claims-handler` · `src/app/assistant` · `e2e/`

## Rules
- Standalone components only, `ChangeDetectionStrategy.OnPush`, signals for state, `input()`/`output()`/`viewChild()` APIs, new control flow (`@if`, `@for`).
- No `any`. No hand-written HTTP calls to `/api` — use the generated OpenAPI client in `core/api`. Never edit generated files.
- Every user-visible string goes through Transloco with keys in BOTH `assets/i18n/en.json` and `de.json`. Mark new DE strings with `"_review": true` until reviewed.
- Format money/dates with de-CH locale (CHF 1'020.00, 28.11.2026).
- Route guards are UX only; the server enforces authorization.
- Accessibility: labels on all form controls, keyboard navigation, axe must stay green.
- The owner is strong in Angular — keep idiomatic, modern Angular 22 code; no legacy patterns (NgModules, `@Input` decorators, zone-based tricks).
