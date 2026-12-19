#!/usr/bin/env bash
# PreToolUse hook: stop Claude from writing to protected files.
# Exit 2 blocks the edit and shows the message on stderr to Claude.
# Edit the PROTECTED list during setup. Needs jq.

PROTECTED=(
  ".env"
  ".env.*"
  "*.pem"
  "*.key"
  "package-lock.json"
  ".git/*"
)

file=$(jq -r '.tool_input.file_path // empty' 2>/dev/null) || {
  echo "protect-files: could not read hook input" >&2
  exit 2
}
[ -z "$file" ] && exit 0

rel="${file#"$CLAUDE_PROJECT_DIR"/}"
name=$(basename "$file")

for pattern in "${PROTECTED[@]}"; do
  # shellcheck disable=SC2053
  if [[ "$rel" == $pattern || "$name" == $pattern ]]; then
    echo "Blocked: $rel is protected by .claude/hooks/protect-files.sh. Ask the developer to change it." >&2
    exit 2
  fi
done

exit 0
