---
paths:
  - "**/src/test/**/*.java"
  - "**/*.spec.ts"
  - "frontend/e2e/**/*"
---

# Testing rules (loaded only when working on test files)

- Tests describe behaviour from the spec's acceptance criteria. One behaviour per test; name tests as sentences (`reimburses_zero_while_deductible_is_open`).
- Arrange–Act–Assert. Prefer AssertJ (`assertThat`) in Java, `expect` in Vitest/Playwright.
- Domain tests: parameterised with **hand-computed Swiss examples** (CHF values written as literals, never recomputed with the production formula).
- No mocking of the class under test. Mock only ports (prefer hand-written fakes over Mockito).
- Integration tests use Testcontainers (real Postgres, real Keycloak in E2E). No H2.
- Always include negative cases: invalid state transitions, IDOR (another user's claim → 404/403), four-eyes self-approval → 403, version conflict → 409.
- Do not edit a test that is already committed in git to make code pass. If a test is wrong, stop and tell the human.
- Claude API calls only in tests tagged `contract` (skipped without an API key).
