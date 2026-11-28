---
name: spec
description: Create a new slice specification in docs/specs/ from a feature idea or issue, using the spec-writer subagent. Use when starting any new feature.
argument-hint: "<feature idea or issue URL>"
---

Create a spec for: $ARGUMENTS

1. If `$ARGUMENTS` is empty, ask the human what the slice should do and stop.
2. Delegate to the `spec-writer` subagent with the feature description and the instruction to follow `docs/specs/000-template.md`.
3. When it returns, show the human: the spec path, the acceptance criteria list, and the "Open questions for the human".
4. Remind: "Read it, fix it in your own words, then set `Status: Approved`. Only then run `/slice <spec>`."

Do not start implementation.
