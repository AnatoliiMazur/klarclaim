# KlarClaim

[![CI](https://github.com/AnatoliiMazur/klarclaim/actions/workflows/ci.yml/badge.svg)](https://github.com/AnatoliiMazur/klarclaim/actions/workflows/ci.yml)

**Back office of a fictional Swiss health insurer.** Policyholders submit medical bills; handlers decide them. A tested Java engine calculates the deductible (*Franchise*) and the 10% co-pay (*Selbstbehalt*). Large claims need a second handler (four-eyes). An AI assistant answers only from Swiss health-insurance law (KVG/KVV/KLV) and cites the exact article.

> 🚧 **Work in progress** — started November 2026. Fictional insurer "Musterkasse AG", synthetic data only, not legal advice.

| | |
|---|---|
| **Live demo** | _coming in v0.1 (January 2027)_ |
| **Stack** | Angular 22 · Spring Boot 4.2 (Java 25) · PostgreSQL 18 + pgvector · Keycloak (OIDC/PKCE) · Claude API · Docker · GitHub Actions |
| **Architecture** | Modular monolith, hexagonal (ports & adapters) per module, boundaries enforced by ArchUnit — see [`docs/adr`](docs/adr) |
| **Quality** | Strict test-first (red `test:` commit before every `feat:`), mutation testing (PIT), Testcontainers, Playwright + axe, retrieval eval in CI |
| **How AI was used** | Built with Claude Code as the main coder, under a documented process: I approve the spec (business rules) → Claude commits failing tests first → implements → multi-agent review with adversarial verification → I review and merge the PR. The first class (`Money`) I wrote by hand to learn Java. Honest log: [`docs/ai-usage.md`](docs/ai-usage.md) |

## Roadmap
- [ ] v0.0.1 — Domain: deductible, co-pay, claim state machine, four-eyes policy
- [ ] v0.1 — Claims API + Angular UI + Keycloak login, deployed live
- [ ] v0.2 — Handler workflow: queue, decisions, four-eyes in service + DB, append-only audit trail
- [ ] v0.3 — Coverage assistant: RAG over Fedlex with Claude citations, refusals, quotas
- [ ] v1.0 — Measured AI quality (eval report, model choice by data), hardening, C4 docs, demo video

## Why this project
I am a frontend developer (since 2017; Angular in production since 2023). KlarClaim is how I grow into full-stack for the Swiss market: Angular + Java/Spring, real enterprise rules (four-eyes, audit, authorization), and AI that is measured rather than demoed.

## Repository guide
- `CLAUDE.md`, `.claude/` — project rules, subagents, skills, hooks for Claude Code
- `docs/specs/` — one spec per vertical slice · `docs/adr/` — architecture decisions · `docs/glossary.md` — Swiss insurance terms

## License
Code: MIT (to be added) · Docs: CC BY 4.0 (to be added) · Swiss federal law texts from fedlex.admin.ch (not protected by copyright, URG Art. 5).
