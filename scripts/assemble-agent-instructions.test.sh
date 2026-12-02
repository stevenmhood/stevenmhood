#!/bin/sh
# Tests for assemble-agent-instructions.sh. Each test runs with a temp HOME.
set -u

SCRIPT="$(cd "$(dirname "$0")" && pwd)/assemble-agent-instructions.sh"
HEADER='<!-- Generated from agent-instructions.d snippets; edit the snippets, not this file. -->'
pass=0
fail=0

check() { # label condition-status
  if [ "$2" -eq 0 ]; then pass=$((pass + 1)); printf 'PASS %s\n' "$1"; else fail=$((fail + 1)); printf 'FAIL %s\n' "$1"; fi
}

new_env() {
  T=$(mktemp -d)
  HOME="$T/home"
  export HOME
  mkdir -p "$HOME" "$T/a" "$T/b"
  OUT="$HOME/.config/agent-instructions/AGENTS.md"
}

# 1. Merge order across two dirs, one blank line between, header first.
new_env
printf '# Top\n' >"$T/a/00-header.md"
printf 'range\n' >"$T/b/50-range.md"
printf 'mid\n' >"$T/a/20-mid.md"
sh "$SCRIPT" "$T/b" "$T/a"
printf '%s\n\n# Top\n\nmid\n\nrange\n' "$HEADER" >"$T/want"
cmp -s "$OUT" "$T/want"
check "merge order across dirs" $?

# 2. Missing and empty dirs are tolerated.
new_env
sh "$SCRIPT" "$T/none" "$T/a"
check "missing and empty dirs exit 0" $?
[ "$(cat "$OUT")" = "$HEADER" ]
check "empty input gives header only" $?

# 3. Duplicate basename fails and writes nothing.
new_env
printf 'x\n' >"$T/a/10-same.md"
printf 'y\n' >"$T/b/10-same.md"
sh "$SCRIPT" "$T/a" "$T/b" 2>"$T/err"
rc=$?
[ "$rc" -ne 0 ] && grep -q '10-same.md' "$T/err" && [ ! -e "$OUT" ]
check "duplicate basename fails" $?

# 4. Symlinks created, point to the canonical file, idempotent.
new_env
printf 'x\n' >"$T/a/10-x.md"
sh "$SCRIPT" "$T/a" && sh "$SCRIPT" "$T/a"
check "second run succeeds" $?
[ "$(readlink "$HOME/.claude/CLAUDE.md")" = "$OUT" ] && [ "$(readlink "$HOME/.codex/AGENTS.md")" = "$OUT" ]
check "both links point to canonical file" $?
[ "$(grep -c x "$OUT")" -eq 1 ]
check "rerun does not duplicate content" $?

# 5. A foreign regular file is not overwritten.
new_env
printf 'x\n' >"$T/a/10-x.md"
mkdir -p "$HOME/.claude"
printf 'mine\n' >"$HOME/.claude/CLAUDE.md"
sh "$SCRIPT" "$T/a" 2>"$T/err"
rc=$?
[ "$rc" -ne 0 ] && [ "$(cat "$HOME/.claude/CLAUDE.md")" = mine ] && grep -q 'CLAUDE.md' "$T/err" && [ ! -e "$OUT" ]
check "foreign regular file kept, run fails" $?

# 6. A previously generated regular file is replaced by the link.
new_env
printf 'x\n' >"$T/a/10-x.md"
mkdir -p "$HOME/.codex"
printf '%s\nold\n' "$HEADER" >"$HOME/.codex/AGENTS.md"
sh "$SCRIPT" "$T/a"
[ -L "$HOME/.codex/AGENTS.md" ]
check "generated regular file replaced by link" $?

# 7. An existing symlink elsewhere is refreshed.
new_env
printf 'x\n' >"$T/a/10-x.md"
mkdir -p "$HOME/.claude"
ln -s /nonexistent "$HOME/.claude/CLAUDE.md"
sh "$SCRIPT" "$T/a"
[ "$(readlink "$HOME/.claude/CLAUDE.md")" = "$OUT" ]
check "stale symlink refreshed" $?

# 8. Output over the size cap fails.
new_env
head -c 30000 /dev/zero | tr '\0' 'a' >"$T/a/10-big.md"
sh "$SCRIPT" "$T/a" 2>/dev/null
[ $? -ne 0 ] && [ ! -e "$OUT" ]
check "oversize output fails" $?

printf '%s passed, %s failed\n' "$pass" "$fail"
[ "$fail" -eq 0 ]
