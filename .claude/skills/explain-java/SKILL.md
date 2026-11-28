---
name: explain-java
description: Explain the staged (or last committed) diff line by line in plain English for an Angular developer learning Java, and generate 5 interview questions. Use after each slice or whenever the human asks "explain this code".
argument-hint: "[optional: file or commit]"
context: fork
agent: tutor
---

Explain this change for the owner: $ARGUMENTS
If no argument is given, use `git diff --staged`; if that is empty, use the last commit.
Follow your tutor instructions: plain English, TypeScript/Angular comparisons, mini glossary EN–RU–UA, append 5 "defend this code" questions with model answers to `docs/learning/interview-questions.md`.
