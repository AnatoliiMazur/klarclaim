#!/usr/bin/env bash
# PreToolUse hook for Bash. Blocks commands that touch secrets or rewrite history.
set -u

cmd="$(jq -r '.tool_input.command // empty')"
[ -z "$cmd" ] && exit 0

block() { echo "BLOCKED by guard-secrets.sh: $1" >&2; exit 2; }

if printf '%s' "$cmd" | grep -Eq '(^|[[:space:]/"'"'"'])\.env(\.[A-Za-z0-9_-]+)?([[:space:]"'"'"']|$)'; then
  block "commands that read or write .env files are not allowed. Secrets stay with the human."
fi
if printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+push([^|;&]*)(--force|--force-with-lease|[[:space:]]-f([[:space:]]|$))'; then
  block "force push is not allowed."
fi
if printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+reset[[:space:]]+--hard'; then
  block "git reset --hard is not allowed. Ask the human."
fi
if printf '%s' "$cmd" | grep -Eiq '(ANTHROPIC_API_KEY|VOYAGE_API_KEY)[[:space:]]*='; then
  block "do not set API keys in commands."
fi
exit 0
