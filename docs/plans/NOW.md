# NOW

Milestone: **M0 — setup** (28.11–30.11.2026) → next: **W1 — Money & cost share** (30.11–06.12)
ai-may-implement-domain: false

Done in M0:
- Spring Boot 4.2.0 skeleton in `backend/` (Java 25, Maven wrapper), `/actuator/health` UP.
- CI on GitHub Actions (`./mvnw verify`), green badge in README, build without warnings.

Next 3 tasks:
1. ADR-0001 (modular monolith + hexagonal + port rule) and ADR-0002 (versions) — written by me via `/adr`.
2. Spec 001: answer the open questions (rounding step, input with > 2 decimals), add missing rows, set `Status: Approved`.
3. W1 start: `Money` value object, tests first, by hand (red `test:` commit before the code).

Blockers / open questions:
- Legal check before making the repo public (details in `private/`).
