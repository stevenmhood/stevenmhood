#!/bin/sh
# Assemble global agent instructions from numbered snippet directories.
# Usage: assemble-agent-instructions.sh <dir>...
# Merges <dir>/*.md from all dirs, sorted by file basename. Output goes to
# $HOME/.config/agent-instructions/AGENTS.md. ~/.claude/CLAUDE.md and
# ~/.codex/AGENTS.md become symlinks to it. A missing dir is skipped.
# Exit 1: duplicate basename, size over the cap, or a foreign file at a link path.
set -eu

HEADER='<!-- Generated from agent-instructions.d snippets; edit the snippets, not this file. -->'
MAX_BYTES=24576
out="$HOME/.config/agent-instructions/AGENTS.md"
links="$HOME/.claude/CLAUDE.md $HOME/.codex/AGENTS.md"

list=$(mktemp)
tmp=
trap 'rm -f "$list" "$tmp"' EXIT

for dir in "$@"; do
  [ -d "$dir" ] || continue
  for f in "$dir"/*.md; do
    [ -f "$f" ] || continue
    printf '%s\t%s\n' "$(basename "$f")" "$f" >>"$list"
  done
done

sorted=$(LC_ALL=C sort "$list")
dups=$(printf '%s\n' "$sorted" | cut -f1 | LC_ALL=C uniq -d)
if [ -n "$dups" ]; then
  printf 'assemble-agent-instructions: duplicate snippet name: %s\n' "$dups" >&2
  exit 1
fi

# Check every link path before any write.
for link in $links; do
  if [ -L "$link" ] || [ ! -e "$link" ]; then continue; fi
  if [ -f "$link" ] && [ "$(head -n 1 "$link")" = "$HEADER" ]; then continue; fi
  printf 'assemble-agent-instructions: %s exists and is not a symlink or a generated file; move it into a snippet first\n' "$link" >&2
  exit 1
done

mkdir -p "$(dirname "$out")"
tmp=$(mktemp "$out.XXXXXX")
{
  printf '%s\n' "$HEADER"
  if [ -n "$sorted" ]; then
    printf '%s\n' "$sorted" | cut -f2- | while IFS= read -r f; do
      printf '\n'
      cat "$f"
    done
  fi
} >"$tmp"

size=$(wc -c <"$tmp")
if [ "$size" -gt "$MAX_BYTES" ]; then
  printf 'assemble-agent-instructions: output is %s bytes; the cap is %s\n' "$size" "$MAX_BYTES" >&2
  exit 1
fi

chmod 0644 "$tmp"
mv "$tmp" "$out"
tmp=

for link in $links; do
  mkdir -p "$(dirname "$link")"
  if [ -f "$link" ] && [ ! -L "$link" ]; then rm -f "$link"; fi
  ln -sfn "$out" "$link"
done
