#!/usr/bin/env bash
# PreToolUse hook for Edit|Write. Reads the tool call JSON on stdin.
# Exit 2 = block the edit (stderr is shown to Claude). Exit 0 = continue with the normal permission flow.
set -u

input="$(cat)"
file="$(printf '%s' "$input" | jq -r '.tool_input.file_path // empty')"
[ -z "$file" ] && exit 0

root="${CLAUDE_PROJECT_DIR:-$(printf '%s' "$input" | jq -r '.cwd // empty')}"
[ -z "$root" ] && root="$(pwd)"
# Path relative to the project root
rel="${file#"$root"/}"

block() { echo "BLOCKED by guard-paths.sh: $1" >&2; exit 2; }

# 1) Locked evaluation data
case "$rel" in
  eval/golden.jsonl|eval/baseline.json)
    block "$rel is locked. Only the human edits the golden set and the baseline." ;;
esac

is_tracked() { git -C "$root" ls-files --error-unmatch -- "$rel" >/dev/null 2>&1; }

# 2) Applied Flyway migrations (already committed) are immutable
case "$rel" in
  backend/src/main/resources/db/migration/V*.sql)
    if is_tracked; then block "$rel is an applied migration. Create a new V<next>__*.sql instead."; fi ;;
esac

# 3) Committed tests must not be changed by agents (new test files are allowed)
case "$rel" in
  */src/test/*|*.spec.ts|frontend/e2e/*)
    if is_tracked && [ "${TEST_EDIT_OK:-0}" != "1" ]; then
      block "$rel is a committed test. Do not change tests to make code pass. Explain the problem to the human. (Human override: start Claude with TEST_EDIT_OK=1.)"
    fi ;;
esac

# 4) Hand-written domain code
case "$rel" in
  backend/*/domain/*)
    if ! grep -q '^ai-may-implement-domain: *true' "$root/docs/plans/NOW.md" 2>/dev/null; then
      block "$rel is in the hand-written domain. Explain to the human what to change and why; the human types it."
    fi ;;
esac

exit 0
