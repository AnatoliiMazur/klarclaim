# Claude Code setup log (also my CCAR-F notes)

Each time I change CLAUDE.md, an agent, a skill, a rule or a hook: date, what, why, what happened. Map it to the exam task statement.

| Date | Change | Why | Result | Exam task |
|---|---|---|---|---|
| 2026-11-28 | Initial scaffold: root + backend + frontend CLAUDE.md, rules (testing, api), 4 agents, 4 skills, 5 hooks | Start of project | — | 3.1, 3.2, 3.3, 1.5 |
| 2026-11-29 | (no change) `deny: Bash(rm -rf *)` blocked an agent command | Permission rule worked as designed | Agent retried without `rm` | 1.5 |
| 2026-12-01 | `quick-verify.sh` Stop hook ignores changes under `/domain/` | During TDD my domain code and tests are red on purpose; the hook blocked the agent after every answer although it may not touch those files | Hook checks only agent-owned backend changes | 1.5 |
| 2026-12-06 | `ai-may-implement-domain: true`; CLAUDE.md, java-implementer, spec-writer, `/slice`, hooks (`session-context`, `quick-verify`), README, ai-usage updated | Claude now writes all code test-first; I keep spec approval and PR review | One flag + `guard-paths.sh` switch who may write the domain; `quick-verify` checks domain again when the flag is on | 3.1, 3.2, 1.5, 5.5 |

## Exam mapping (from ../ccar-f exam guide)
- 3.1 CLAUDE.md hierarchy & @import → `CLAUDE.md` imports `@docs/plans/NOW.md`; nested `backend/CLAUDE.md`, `frontend/CLAUDE.md`.
- 3.2 Skills (`context: fork`, `allowed-tools`, `argument-hint`, `disable-model-invocation`) → `.claude/skills/*`.
- 3.3 Path-specific rules (`paths:` globs) → `.claude/rules/testing.md`, `api-conventions.md`.
- 3.4 Plan mode vs direct → `/slice` step 1 is a plan; tiny fixes go direct.
- 3.6 Claude Code in CI → later: PR review job in GitHub Actions.
- 1.5 Hooks for tool interception → `.claude/hooks/guard-*.sh`.
- 4.6 Multi-pass review → `reviewer` → `test-auditor` (W11) → me.
- 5.5 Human review workflows → the gates in `/slice`.
- 5.6 Provenance → assistant citations (W9).
- 2.4 MCP → optional MCP server (buffer weeks).
