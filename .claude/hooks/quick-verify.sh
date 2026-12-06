#!/usr/bin/env bash
# Stop hook. If Claude changed backend or frontend code, run a fast check before it may stop.
# Exit 2 = Claude must continue and fix the failure (stderr is shown to it).
set -u

input="$(cat)"
# Avoid endless loops: if we already forced a continuation, let Claude stop.
[ "$(printf '%s' "$input" | jq -r '.stop_hook_active // false')" = "true" ] && exit 0

root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
cd "$root" || exit 0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

changed="$(git status --porcelain --untracked-files=all 2>/dev/null)"
[ -z "$changed" ] && exit 0
log="$(mktemp -t klarclaim-verify)"

# Changed backend paths (strip the 2-letter status; for renames keep the new path).
backend_changed="$(printf '%s\n' "$changed" | cut -c4- | sed 's/.* -> //' | grep '^backend/')"
# While the human owns the domain (ai-may-implement-domain: false), domain code and its tests
# are red on purpose during the human's TDD and the agent may not touch them, so they do not block.
# When Claude writes the domain (flag true), every backend change is checked.
if grep -q '^ai-may-implement-domain: *true' docs/plans/NOW.md 2>/dev/null; then
  agent_backend="$backend_changed"
else
  agent_backend="$(printf '%s\n' "$backend_changed" | grep -v '/domain/')"
fi

if [ -n "$agent_backend" ] && [ -x backend/mvnw ]; then
  if ! (cd backend && ./mvnw -q -Dgroups=unit test) >"$log" 2>&1; then
    echo "quick-verify: backend compilation or unit tests failed. Fix before finishing:" >&2
    tail -40 "$log" >&2
    rm -f "$log"; exit 2
  fi
fi

if printf '%s\n' "$changed" | grep -q 'frontend/' && [ -f frontend/package.json ] && [ -d frontend/node_modules ]; then
  if ! (cd frontend && npx ng test --watch=false) >"$log" 2>&1; then
    echo "quick-verify: frontend unit tests failed. Fix before finishing:" >&2
    tail -40 "$log" >&2
    rm -f "$log"; exit 2
  fi
fi
rm -f "$log"
exit 0
