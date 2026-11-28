---
name: slice
description: Orchestrate one vertical slice from an Approved spec - plan, red tests, implementation by subagents, verification, review, tutor. Stops at human gates. Use when the human says to implement a spec.
argument-hint: "<path to approved spec, e.g. docs/specs/002-claims-api.md>"
---

Implement the slice described in: $ARGUMENTS

Follow these steps strictly. **STOP and wait for the human at every GATE.**

0. Read the spec. If `Status` is not `Approved`, stop and tell the human.
1. **Plan** (plan mode style): list files to create/change, migration name, tests to write, risks. Keep the slice under ~400 changed lines; propose a split if bigger.
   → **GATE 1:** human approves the plan.
2. **Red tests.**
   - Domain behaviour: do NOT write it. Print the list of domain tests the human should write by hand (with the CHF examples from the spec), then wait.
   - Adapters / API / UI: if a `test-writer` subagent exists, delegate to it; otherwise write the tests yourself in new files only.
   - Run them and confirm they FAIL for the right reason.
   → **GATE 2:** human reads the tests and commits them: `git commit -m "test: <slice>"`.
3. **Implement**: delegate backend work to `java-implementer` (and frontend to `angular-implementer` once it exists). Give each the spec path and the test names.
4. **Verify**: run `./mvnw verify` (and `npm test` if the frontend changed). If red, send the failure back to the implementer. Never edit committed tests.
5. **Review**: delegate to `reviewer`. Show BLOCKING items; fix them via the implementer.
   → **GATE 3:** human triages review findings.
6. **Tutor**: delegate to `tutor` on the staged diff.
   → Remind the human: answer the 5 questions aloud in English, review every hunk (`git add -p` or `reslop`), write the PR description (What / Why / AI usage / How I verified / What I learned), add a line to `docs/ai-usage.md`, set the spec to `Status: Done`, update `docs/plans/NOW.md`.
