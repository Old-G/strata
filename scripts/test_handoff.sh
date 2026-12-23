#!/usr/bin/env bash
# Behavioural test for skills/handoff/SKILL.md — runs the shell block the skill tells the agent to
# run (extracted from the skill, not copied here) in throwaway repos: is this a linked worktree, and
# which fallback folder does this checkout use.
#
# Usage: bash scripts/test_handoff.sh          (exit 0 = all green)

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL="$ROOT/skills/handoff/SKILL.md"
pass=0; fail=0
ok()   { echo "  ✓ $1"; pass=$((pass+1)); }
bad()  { echo "  ✗ $1"; fail=$((fail+1)); }
check(){ if [ "$2" = "$3" ]; then ok "$1"; else bad "$1 (got '$2', want '$3')"; fi; }

WORK="$(cd "$(mktemp -d)" && pwd -P)"
trap 'rm -rf "$WORK"' EXIT
export CLAUDE_CONFIG_DIR="$WORK/config"

# The first ```bash block of the skill.
awk '/^ *```bash$/{on=1; next} on && /^ *```$/{exit} on' "$SKILL" > "$WORK/orient.sh"
orient() { (cd "$1" && bash "$WORK/orient.sh" 2>/dev/null); }
kind()     { orient "$1" | sed -n 's/^checkout: //p'; }
fallback() { orient "$1" | sed -n 's/^fallback: //p'; }

mkrepo() {
  mkdir -p "$1/sub/deep" && git init -q "$1" && touch "$1/sub/deep/f"
  git -C "$1" -c core.hooksPath=/dev/null add -A
  git -C "$1" -c core.hooksPath=/dev/null -c user.email=t@example.com -c user.name=T commit -qm base
}
mkrepo "$WORK/work/api"; mkrepo "$WORK/personal/api"
git -C "$WORK/work/api" worktree add -q "$WORK/wt" -b feat
mkdir -p "$WORK/plain"

echo "== handoff: main checkout or linked worktree =="
check "main checkout, at its root"          "$(kind "$WORK/work/api")" "main"
check "main checkout, from a subdirectory"  "$(kind "$WORK/work/api/sub")" "main"
check "main checkout, two levels down"      "$(kind "$WORK/work/api/sub/deep")" "main"
check "linked worktree, at its root"        "$(kind "$WORK/wt")" "linked"
check "linked worktree, from a subdirectory" "$(kind "$WORK/wt/sub")" "linked"
check "a plain folder is not a worktree"    "$(kind "$WORK/plain")" "main"

echo "== handoff: the fallback folder belongs to one checkout =="
a="$(fallback "$WORK/work/api")"; b="$(fallback "$WORK/personal/api")"
check "it sits under the Claude config dir" "$(dirname "$a")" "$CLAUDE_CONFIG_DIR/handoff"
if [ -n "$a" ] && [ "$a" != "$b" ]; then ok "same folder name, different checkouts → different folders"; else bad "work/api and personal/api share '$a'"; fi
check "the same checkout keeps its folder from a subdirectory" "$(fallback "$WORK/work/api/sub")" "$a"

echo "Handoff: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
