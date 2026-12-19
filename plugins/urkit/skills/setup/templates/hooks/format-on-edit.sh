#!/usr/bin/env bash
# PostToolUse hook: format the file Claude just wrote or edited.
# Replace the commands in the case block with the project's real formatters.
# Needs jq. Never fails the tool call: formatting problems are reported only.

command -v jq >/dev/null 2>&1 || exit 0

file=$(jq -r '.tool_input.file_path // .tool_input.notebook_path // empty' 2>/dev/null)
[ -z "$file" ] && exit 0
[ -f "$file" ] || exit 0

case "$file" in
  *.ts|*.tsx|*.js|*.jsx|*.json|*.css|*.md)
    npx --no-install prettier --write "$file" >/dev/null 2>&1 ;;
  *.py)
    ruff format "$file" >/dev/null 2>&1 ;;
  *.cls|*.trigger)
    npx --no-install prettier --plugin=prettier-plugin-apex --write "$file" >/dev/null 2>&1 ;;
  *)
    exit 0 ;;
esac

exit 0
