# NOW

Milestone: **M0 — setup** (28.11–30.11.2026) → next: **W1 — Money & cost share** (30.11–06.12)
ai-may-implement-domain: true

Done:
- M0: Spring Boot 4.2.0 skeleton, CI on GitHub Actions, green badge, build without warnings.
- W1: spec 001 Approved (Decisions 1–4); `Money` value object written by hand, test-first (PR #1, merged).
- 2026-12-06: process change — Claude writes all code test-first; I approve specs and review PRs.
- PR #2: `Money` review follow-ups (trailing zeros accepted, HALF_UP tie row) — in review.

Next 3 tasks:
1. Merge PR #2 (no squash), then restart Claude **without** `TEST_EDIT_OK` (test lock back on).
2. `CostShareRules` + `ReimbursementCalculator` (spec 001 rows 1–10 + negative cases) — red tests first.
3. ADR-0001 (modular monolith + hexagonal + port rule) and ADR-0002 (versions) — Claude drafts, I accept.

Blockers / open questions:
- Legal check before making the repo public (details in `private/`).
