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
echo "Domain: $(grep -m1 -o 'ai-may-implement-domain: *[a-z]*' docs/plans/NOW.md 2>/dev/null || echo 'ai-may-implement-domain: false') (true = Claude writes domain code test-first)."
echo "Reminder: test-first (red test: commit before code); committed tests are locked."
exit 0
