---
name: adr
description: Draft a new Architecture Decision Record (MADR format) in docs/adr/ with the next number. Claude writes the draft from the project context; the human reviews it and sets Status to Accepted.
argument-hint: "<decision title>"
allowed-tools: Read, Glob, Grep, Write
---

Draft an ADR titled: $ARGUMENTS

1. Find the highest number in `docs/adr/NNNN-*.md` and use the next one (4 digits).
2. Read `docs/adr/0000-template.md`, `CLAUDE.md`, related specs and earlier ADRs. Base every statement on the real project (versions from `backend/pom.xml`, rules from `CLAUDE.md`, decisions in specs). Do not invent facts; mark anything unverified as "to verify".
3. Write `docs/adr/NNNN-<kebab-title>.md` from the template: title, today's date, `Status: Proposed`, `Author: Claude (draft), reviewed by Anatolii`. Fill Context, at least 2 real Options with pros/cons, Decision with the reason, Consequences (good, bad, signal to revisit), Links.
4. Simple, short English (the owner is B1 and must be able to explain it in an interview). Under one page.
5. Tell the human what to check: the decision and its reasons, anything marked "to verify". Only the human sets `Status: Accepted`.
