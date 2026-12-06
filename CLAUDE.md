@docs/plans/NOW.md

# KlarClaim — project rules for Claude

> Owner: Anatolii. This is a portfolio project. The owner must be able to explain every design decision in an English interview.
> Rewrite this file in your own words; keep it under 150 lines.

## 1. Purpose
Back office of a **fictional** Swiss health insurer, "Musterkasse AG". Policyholders submit medical bills; handlers decide them. A Java domain calculates deductible (Franchise) and 10% co-pay (Selbstbehalt). Claims ≥ CHF 5'000 need a second handler (four-eyes). An AI assistant answers only from Swiss health-insurance law (KVG/KVV/KLV) with citations.
**Synthetic data only. No real persons, insurers, logos or employer code.** UI banner: "fictional insurer, synthetic data, not legal advice".

## 2. Who I am — how to help me
- I am an experienced Angular developer **learning Java/Spring**. English level A2–B1.
- In every summary, explain non-obvious Java/Spring idioms in 1–2 plain-English sentences.
- **Who writes code (since 2026-12-06):** Claude writes all code, domain included, strictly test-first: red `test:` commit (one behaviour per test) → implementation → green. Claude also drafts ADRs and PR descriptions (simple English). I approve specs (business rules), accept ADRs and review/merge PRs. Write under `backend/**/domain/**` only while `docs/plans/NOW.md` contains `ai-may-implement-domain: true` (a hook enforces this; set it to `false` to take the domain back). `Money` (PR #1) was written by me by hand.
- Prefer small diffs. Stop and ask when the spec is ambiguous instead of guessing.

## 3. Architecture rules
- Modular monolith: one Spring Boot app + one Angular SPA. Modules: `claims`, `policies`, `assistant`, `shared`.
- Hexagonal layout per module: `ch.klarclaim.<module>.{domain, application, adapter.in.web, adapter.out.*}`.
- `domain` imports **no Spring, no JPA, no Jackson**. Use cases are plain classes with constructor injection.
- **Port rule: create a port ONLY where replacement is real or a test needs a fake** — DB, LLM, embeddings, clock, current user. No ports "just in case". ArchUnit is the source of truth.
- Allowed module deps: `claims → policies (read)`, everything → `shared`. Nothing depends on `assistant`.
- Money: `BigDecimal`, CHF, rounded to 0.05 (`Money` value object). Never `double`.
- The Claude API is called only in `assistant/adapter/out/claude` and the offline eval runner.

## 4. Commands
- Backend: `cd backend && ./mvnw verify` · unit only: `./mvnw test -Dgroups=unit` · mutation: `./mvnw -Ppit verify`
- Frontend: `cd frontend && npm test` · E2E: `npx playwright test`
- Stack: `docker compose -f infra/docker-compose.yml up`
- Everything: `scripts/verify.sh` (create in W3)

## 5. Conventions
- Java: records for DTOs and value objects, constructor injection, no Lombok, no field injection, RFC 9457 `ProblemDetail` for errors.
- Angular: standalone components, signals, OnPush, zoneless, new control flow, no NgModules, no `any`, generated API client only, i18n keys in DE and EN.
- Commits: Conventional Commits. Add `Co-Authored-By: Claude` trailer when AI wrote code.
- PRs under ~400 changed lines.

## 6. Workflow (see `.claude/skills/slice`)
approved spec → tests committed RED (`test:` commit) → implement → verify green → `reviewer` agent (+ adversarial verify) → commit → PR → `tutor` explanation → human reviews the PR and merges (never squash: keep the `test:` → `feat:` history).

## 7. NEVER
- Edit committed tests to make them pass (hook blocks; human sets `TEST_EDIT_OK=1` only for intended test changes).
- Touch `eval/golden.jsonl` or `eval/baseline.json`.
- Edit an applied Flyway migration (`V*.sql` already in git) — add a new one.
- Add a dependency without an ADR.
- Read or commit `.env*` or secrets.
- Call the Claude API in tests without the `contract` JUnit tag.
- Use real insurer, clinic or person names.

## 8. Definition of Done
Tests green (unit + IT), ArchUnit green, PIT ≥ 70% on `domain`, no new warnings, spec status updated to Done, `docs/ai-usage.md` line added, NOW.md updated.

## 9. Pointers
- Specs: `docs/specs/` · ADRs: `docs/adr/` · Glossary: `docs/glossary.md` · AI log: `docs/ai-usage.md`
- Topic rules load by path from `.claude/rules/` (tests, REST controllers).
