# How AI was used in KlarClaim

> Honest log, written by me (Anatolii). Recruiters: this file shows how I work with Claude Code — what I let the agents do, what I did myself, and what I caught.

## Rules I follow
- **Until 2026-12-06** I wrote the domain and its tests by hand (the `Money` value object, PR #1). Hooks blocked agents there.
- **Since 2026-12-06** Claude writes all code, domain included. Reason: limited time while job hunting; I chose to spend it on product decisions, review and interview preparation instead of typing Java.
- The process did not change: I approve the spec and its business rules; tests are committed red **before** the code, one behaviour per test; a reviewer agent plus adversarial verifiers check every PR; I review and merge it.
- A switch in `docs/plans/NOW.md` (`ai-may-implement-domain`) and a hook control whether agents may touch the domain.
- Claude also drafts ADRs, PR descriptions and this log; I review them, correct them and approve (`Status: Accepted`, merge).

## Summary (update weekly)
| Metric | Value |
|---|---|
| PRs merged | 0 |
| PRs where AI wrote most of the code | 0 |
| AI diffs I rejected or rewrote | 0 |
| Bugs/AI mistakes caught in review | 0 |
| Changes to CLAUDE.md / agents / skills / hooks | 0 |

## Log
| Date | PR / slice | What AI did | What I did | What I caught / changed |
|---|---|---|---|---|
| 2026-11-28/30 | M0 setup | Spring Boot skeleton, CI workflow, Mockito agent fix, project scaffold | Reviewed and approved each change | — |
| 2026-12-03 | #1 `Money` (spec 001) | Explained Java concepts, reviewed my code (3 lenses + adversarial verify), found a weak rounding test row | Wrote `Money` and `MoneyTest` by hand, test-first | AI had committed my empty files into a docs commit by mistake and broke CI; it fixed it |
| 2026-12-06 | Process change | — | Decided Claude writes all code from now on, test-first | — |
