#!/usr/bin/env bash
# SessionStart hook. Stdout is added to Claude's context.
set -u
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
cd "$root" || exit 0

echo "== KlarClaim session context =="
echo "Open specs (not Done):"
grep -l -E '^Status: *(Draft|Approved)' docs/specs/[0-9]*.md 2>/dev/null | grep -v '/000-' | sed 's/^/  - /' || true
if [ -f docs/eval/latest.txt ]; then
  echo "Last retrieval eval: $(head -1 docs/eval/latest.txt)"
fi
echo "Reminder: domain code and its tests are written by the human; committed tests are locked."
exit 0
