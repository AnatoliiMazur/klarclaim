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

changed="$(git status --porcelain 2>/dev/null)"
[ -z "$changed" ] && exit 0
log="$(mktemp -t klarclaim-verify)"

if printf '%s\n' "$changed" | grep -q 'backend/' && [ -x backend/mvnw ]; then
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
