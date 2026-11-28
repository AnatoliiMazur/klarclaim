# How AI was used in KlarClaim

> Honest log, written by me (Anatolii). Recruiters: this file shows how I work with Claude Code — what I let the agents do, what I did myself, and what I caught.

## Rules I follow
- I write the domain (`backend/**/domain/**`) and its tests by hand. Hooks block agents there.
- Agents write adapters, boilerplate and UI from specs I approved. Tests are committed **before** the code.
- I review every hunk before committing (`git add -p` / reslop).
- I write ADRs, PR descriptions and this file myself; AI may fix grammar only.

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
