#!/usr/bin/env bash
# PostToolUse hook for Edit|Write. Formats only the changed file, if a formatter is available.
# Never blocks: always exits 0.
set -u

file="$(jq -r '.tool_input.file_path // empty')"
[ -z "$file" ] || [ ! -f "$file" ] && exit 0
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"

case "$file" in
  *.ts|*.html|*.scss|*.css|*.json)
    prettier="$root/frontend/node_modules/.bin/prettier"
    [ -x "$prettier" ] && "$prettier" --write --log-level warn "$file" >/dev/null 2>&1 ;;
  *.java)
    # Enabled after Spotless (google-java-format) is added to backend/pom.xml in W1.
    if [ -x "$root/backend/mvnw" ] && grep -q 'spotless-maven-plugin' "$root/backend/pom.xml" 2>/dev/null; then
      (cd "$root/backend" && ./mvnw -q spotless:apply -DspotlessFiles=".*/$(basename "$file")" >/dev/null 2>&1)
    fi ;;
esac
exit 0
