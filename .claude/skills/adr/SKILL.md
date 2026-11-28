---
name: adr
description: Create a new Architecture Decision Record (MADR format) in docs/adr/ with the next number. The human writes the content.
argument-hint: "<decision title>"
disable-model-invocation: true
allowed-tools: Read, Glob, Write
---

Create an ADR titled: $ARGUMENTS

1. Find the highest number in `docs/adr/NNNN-*.md` and use the next one (4 digits).
2. Copy `docs/adr/0000-template.md` to `docs/adr/NNNN-<kebab-title>.md`, fill the title, date (today) and `Status: Proposed`. Leave every section body as the template's guiding questions.
3. Do NOT write the decision for the human. Instead, under each section add 2–3 short **questions** that help the human think (e.g. "What would break if we chose option B?").
4. Tell the human: "Write it in your own English first. Then ask me to check grammar only — I will not change the meaning."
