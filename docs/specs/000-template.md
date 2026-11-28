# NNN — <Slice title>

Status: Draft   <!-- Draft → Approved (human only) → Done -->
Issue: #
PR: #
ai-may-implement-domain: false
Milestone:

## User story
As a <role>, I want <capability>, so that <benefit>.

## Business rules
- …

## Acceptance criteria
Given …
When …
Then …

Negative cases (always consider): wrong role · other user's data (IDOR) · invalid state transition · version conflict (409) · four-eyes self-approval (403) · invalid input (400).

## API contract
| Method | Path | Role | Request | Response | Errors (ProblemDetail code) |
|---|---|---|---|---|---|

## Data changes
- New migration `V<n>__<desc>.sql`: …

## Test list
- Domain (human):
- Adapter / IT (Testcontainers):
- UI / E2E (Vitest / Playwright):

## Out of scope
- …

## Open questions for the human
1. …
