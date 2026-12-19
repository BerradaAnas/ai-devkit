#!/usr/bin/env bash
# Checks the hook templates with sample input. Run from the repo root:
#   bash tests/test-hooks.sh
set -u

HOOKS="$(cd "$(dirname "$0")/.." && pwd)/plugins/urkit/skills/setup/templates/hooks"
export CLAUDE_PROJECT_DIR=/project
fails=0

check() { # name expected actual
  if [ "$2" = "$3" ]; then echo "ok    $1"; else echo "FAIL  $1 (expected exit $2, got $3)"; fails=$((fails + 1)); fi
}

input() { printf '{"tool_name":"Edit","tool_input":{"file_path":"%s"}}' "$1"; }

# protect-files.sh: exit 2 blocks, exit 0 allows
for path in /project/.env /project/.env.local /project/certs/key.pem /project/id.key \
            /project/package-lock.json /project/.git/config; do
  input "$path" | bash "$HOOKS/protect-files.sh" 2>/dev/null
  check "protect blocks ${path#/project/}" 2 $?
done
for path in /project/src/app.ts /project/README.md /project/.envrc.example \
            /project/.env.example /project/config/.env.sample; do
  input "$path" | bash "$HOOKS/protect-files.sh" 2>/dev/null
  check "protect allows ${path#/project/}" 0 $?
done
printf '{"tool_name":"NotebookEdit","tool_input":{"notebook_path":"/project/.env"}}' \
  | bash "$HOOKS/protect-files.sh" 2>/dev/null
check "protect blocks NotebookEdit on .env" 2 $?
echo 'not json' | bash "$HOOKS/protect-files.sh" 2>/dev/null
check "protect blocks unreadable input" 2 $?
echo '{}' | bash "$HOOKS/protect-files.sh" 2>/dev/null
check "protect allows input with no file" 0 $?

# protect-files.sh without jq on PATH: blocks with a clear message
nojq=$(mktemp -d)
for tool in bash basename; do ln -s "$(command -v "$tool")" "$nojq/$tool"; done
msg=$(input /project/src/app.ts | PATH="$nojq" bash "$HOOKS/protect-files.sh" 2>&1)
check "protect blocks when jq is missing" 2 $?
case "$msg" in *"jq is not installed"*) echo "ok    protect explains missing jq" ;;
  *) echo "FAIL  protect explains missing jq (got: $msg)"; fails=$((fails + 1)) ;; esac

# format-on-edit.sh: never fails the tool call
for payload in "$(input /project/missing.ts)" '{}' 'not json'; do
  echo "$payload" | bash "$HOOKS/format-on-edit.sh" 2>/dev/null
  check "format exits 0 for: ${payload:0:40}" 0 $?
done
input /project/src/app.ts | PATH="$nojq" bash "$HOOKS/format-on-edit.sh" 2>/dev/null
check "format exits 0 when jq is missing" 0 $?
rm -rf "$nojq"

# JSON templates parse
for f in "$HOOKS"/../*.json; do
  jq . "$f" >/dev/null 2>&1
  check "parses $(basename "$f")" 0 $?
done

echo
[ "$fails" -eq 0 ] && echo "All hook checks passed." || { echo "$fails check(s) failed."; exit 1; }
