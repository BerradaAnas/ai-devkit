#!/usr/bin/env bash
# PreToolUse hook: stop Claude from writing to protected files.
# Exit 2 blocks the edit and shows the message on stderr to Claude.
# Edit the PROTECTED and ALLOWED lists during setup. Needs jq.

PROTECTED=(
  ".env"
  ".env.*"
  "*.pem"
  "*.key"
  "package-lock.json"
  ".git/*"
)

# Checked first: files that match a protected pattern but are safe to edit.
ALLOWED=(
  "*.example"
  "*.sample"
  "*.template"
)

if ! command -v jq >/dev/null 2>&1; then
  echo "protect-files: jq is not installed, so edits are blocked to keep protected files safe. Install jq (brew install jq, apt install jq, or winget install jqlang.jq) or remove this hook from .claude/settings.json." >&2
  exit 2
fi

file=$(jq -r '.tool_input.file_path // .tool_input.notebook_path // empty' 2>/dev/null) || {
  echo "protect-files: could not read hook input" >&2
  exit 2
}
[ -z "$file" ] && exit 0

rel="${file#"$CLAUDE_PROJECT_DIR"/}"
name=$(basename "$file")

for pattern in "${ALLOWED[@]}"; do
  # shellcheck disable=SC2053
  [[ "$name" == $pattern ]] && exit 0
done

for pattern in "${PROTECTED[@]}"; do
  # shellcheck disable=SC2053
  if [[ "$rel" == $pattern || "$name" == $pattern ]]; then
    echo "Blocked: $rel is protected by .claude/hooks/protect-files.sh. Ask the developer to change it." >&2
    exit 2
  fi
done

exit 0
