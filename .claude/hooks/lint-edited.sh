#!/usr/bin/env bash
# PostToolUse hook: lint the one file Claude just edited and hand failures back (exit 2 sends stderr to Claude).
# Uses only linters installed in the project (nearest node_modules or .venv, walking up); does nothing without them.
set -u

# -I: never import a json.py that happens to sit in the current folder.
file=$(python3 -I -c 'import json, sys; print(json.load(sys.stdin).get("tool_input", {}).get("file_path", ""))')
[ -n "$file" ] && [ -f "$file" ] || exit 0
dir=$(cd "$(dirname "$file")" && pwd -P)
file="$dir/$(basename "$file")"

# Only this repository and its worktrees: a file in another clone would make us run that clone's binaries.
root=$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null) || exit 0
common=$(git -C "$dir" rev-parse --path-format=absolute --git-common-dir 2>/dev/null) || exit 0
project_common=$(git -C "${CLAUDE_PROJECT_DIR:-/}" rev-parse --path-format=absolute --git-common-dir 2>/dev/null) || exit 0
[ "$common" = "$project_common" ] || exit 0
# Ignored files (downloads, extracted archives, build output) are not ours: do not run binaries found next to them.
git -C "$root" check-ignore -q "$file" && exit 0

# Print the nearest folder, from the edited file up to the repository root, that contains the given executable.
find_base() {
  local base="$dir"
  while :; do
    [ -x "$base/$1" ] && { printf '%s\n' "$base"; return 0; }
    [ "$base" = "$root" ] || [ "$base" = "/" ] && return 1
    base=$(dirname "$base")
  done
}

case "$file" in
  *.ts | *.tsx | *.js | *.jsx | *.mjs)
    base=$(find_base node_modules/.bin/eslint) || exit 0
    # --no-warn-ignored needs flat config (the ESLint 9+ default).
    if ! out=$(cd "$base" && node_modules/.bin/eslint --no-warn-ignored "$file" 2>&1); then
      printf 'eslint failed on %s. Fix the cause the message names, do not disable the rule:\n%s\n' "$file" "$out" >&2
      exit 2
    fi
    ;;
  *.py)
    base=$(find_base .venv/bin/ruff) || exit 0
    if ! out=$(cd "$base" && .venv/bin/ruff check --quiet --force-exclude "$file" 2>&1); then
      printf 'ruff failed on %s. Fix the cause the message names, do not disable the rule:\n%s\n' "$file" "$out" >&2
      exit 2
    fi
    ;;
esac
exit 0
