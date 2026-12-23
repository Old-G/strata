#!/usr/bin/env bash
# Validate the Strata plugin structure. Run locally or in CI.
# Exit non-zero on any failure. No external deps beyond bash + python3.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
fail=0
err() { echo "  ✗ $1"; fail=1; }
ok()  { echo "  ✓ $1"; }

echo "== 1. JSON manifests parse =="
for f in .claude-plugin/plugin.json .claude-plugin/marketplace.json templates/core/claude-settings-hook.json; do
  if python3 -c "import json,sys; json.load(open('$f'))" 2>/dev/null; then ok "$f"; else err "$f is not valid JSON"; fi
done

echo "== 2. plugin.json has required 'name' =="
python3 -c "import json; assert json.load(open('.claude-plugin/plugin.json')).get('name'), 'missing name'" 2>/dev/null \
  && ok "plugin.json name present" || err "plugin.json missing 'name'"

echo "== 2b. plugin.json component fields match the manifest schema =="
# Convention (verified against every official plugin): the standard dirs
# skills/, agents/, commands/, hooks/hooks.json are AUTO-DISCOVERED — so the
# manifest needs NO component-path fields at all. If you DO add them, the schema
# is strict: `agents` entries must be .md FILE paths (not a directory), `skills`
# entries are directory paths starting with "./". A folder string in `agents`
# (e.g. "./agents/") is rejected with "agents: Invalid input".
python3 - <<'PY' && ok "component fields valid (or absent — auto-discovered)" || err "plugin.json component field violates the manifest schema"
import json, sys
m = json.load(open(".claude-plugin/plugin.json"))
bad = False
def entries(v):
    return v if isinstance(v, list) else ([v] if isinstance(v, str) else [])
for item in entries(m.get("agents")):
    if not item.endswith(".md"):
        print(f"  agents: {item!r} must be a .md FILE path, not a directory "
              f"(remove the field — agents/ is auto-discovered)", file=sys.stderr); bad = True
for key in ("skills", "commands"):
    for item in entries(m.get(key)):
        if not item.startswith("./"):
            print(f"  {key}: {item!r} must start with './'", file=sys.stderr); bad = True
sys.exit(1 if bad else 0)
PY

echo "== 2c. one version, stamped everywhere it is claimed =="
# A version nobody can read is not a version. The entry skill carries the stamp
# so ANY session can answer "which Strata is running" from the skill listing
# alone -- no shell, no invocation, and it works in a repo that never adopted
# Strata (where `.strata/version` does not exist). That is only true while the
# stamps agree, so plugin.json is the single source and every other claim about
# the version is checked against it, in BOTH directions: a stamp may not go
# stale, and it may not go missing.
python3 - <<'PY' && ok "version stamps agree (plugin.json = marketplace.json = using-strata = CLAUDE.md)" || err "version stamp check failed (see above)"
import json, re, sys

bad = False
def fail(msg):
    global bad
    print(f"  {msg}", file=sys.stderr); bad = True

version = json.load(open(".claude-plugin/plugin.json"))["version"]

mk = json.load(open(".claude-plugin/marketplace.json"))["plugins"][0].get("version")
if mk != version:
    fail(f".claude-plugin/marketplace.json: v{mk} != plugin.json v{version}")

SKILL = "skills/using-strata/SKILL.md"
text = open(SKILL, encoding="utf-8").read()
parts = text.split("---", 2)
front, body = (parts[1], parts[2]) if len(parts) == 3 else ("", text)

def stamps(s):
    return re.findall(r"v(\d+\.\d+\.\d+)", s)

for where, chunk in (("description", front), ("body", body)):
    found = stamps(chunk)
    if not found:
        fail(f"{SKILL}: no version stamp in the {where} -- a session cannot tell v{version} from any other build")
    for got in found:
        if got != version:
            fail(f"{SKILL} ({where}): stamped v{got}, plugin.json says v{version}")

claude_md = open("CLAUDE.md", encoding="utf-8").read()
found = stamps(claude_md)
if not found:
    fail(f"CLAUDE.md: no version stamp -- the repo's own status line no longer says which build it describes")
for got in found:
    if got != version:
        fail(f"CLAUDE.md: stamped v{got}, plugin.json says v{version}")

sys.exit(1 if bad else 0)
PY

echo "== 2d. templates/core/scripts.history lists every shipped template version =="
# strata_upgrade_check.sh --apply-safe (SessionStart auto-sync, strata-upgrade-all)
# replaces an installed script only when it matches a version listed here. A
# stale manifest makes every file edited in this release look locally modified.
if bash scripts/gen_template_history.sh --check 2>/dev/null; then
  ok "scripts.history is current"
else
  err "templates/core/scripts.history is stale — run: bash scripts/gen_template_history.sh"
fi

echo "== 3. every skill has name + description frontmatter =="
for f in skills/*/SKILL.md; do
  [ -f "$f" ] || continue
  grep -q '^name:' "$f"        || err "$f missing 'name:'"
  grep -q '^description:' "$f" || err "$f missing 'description:'"
  grep -q '^name:' "$f" && grep -q '^description:' "$f" && ok "$f"
done

echo "== 4. every council agent has name + description + tools =="
for f in agents/*.md; do
  [ -f "$f" ] || continue
  grep -q '^name:' "$f" && grep -q '^description:' "$f" && grep -q '^tools:' "$f" \
    && ok "$f" || err "$f missing name/description/tools frontmatter"
done

echo "== 5. shell templates pass 'bash -n' =="
for f in $(find templates -name '*.sh') bin/*; do
  bash -n "$f" 2>/dev/null && ok "$f" || err "$f has a shell syntax error"
done

echo "== 5b. root install.sh parses =="
if [ -f install.sh ]; then
  sh -n install.sh 2>/dev/null && ok "install.sh" || err "install.sh has a shell syntax error"
fi

echo "== 6. python templates parse =="
for f in $(find templates -name '*.py'); do
  python3 -c "import ast; ast.parse(open('$f').read())" 2>/dev/null && ok "$f" || err "$f has a syntax error"
done

echo "== 7. no private markers in tracked files (public repo) =="
# Built in: a real home directory. Your own words (names, hosts, projects) go one ERE per line
# into .strata/private-markers — gitignored, so the list itself is never published.
# (case-sensitive: /Users/USER placeholders are fine)
hits="$(git grep -nIE '/(Users|home)/[a-z][a-z0-9_-]+/' -- . ':!wiki/diagrams/*.html' 2>/dev/null)"
if [ -f .strata/private-markers ]; then
  markers=""
  while IFS= read -r m; do
    case "$m" in ''|'#'*) continue ;; esac
    markers="${markers:+$markers|}$m"
  done < .strata/private-markers
  [ -n "$markers" ] && hits="$hits$(git grep -nIiE "$markers" -- . ':!wiki/diagrams/*.html' ':!.strata/private-markers' 2>/dev/null)"
fi
if [ -n "$hits" ]; then
  printf '%s\n' "$hits" | cut -c1-160 >&2
  err "private marker found in tracked files (above)"
else
  ok "no private markers in tracked files"
fi

echo "== 8. skill descriptions are bilingual trigger specs (C1) =="
# The description is the ENTIRE routing surface at dispatch time: Claude matches
# the user's actual words against it. So every skill must carry concrete trigger
# phrases in BOTH languages the user types (EN + RU, inline — ADR #2), and a
# "Do NOT use when" guard, because over-broad descriptions are the classic
# false-trigger failure mode.
python3 - <<'PY' && ok "all skills carry EN+RU triggers, a length-safe description, and a Do-NOT guard" || err "skill description/guard check failed (see above)"
import glob, re, sys

MAX = 1024
bad = False
for path in sorted(glob.glob("skills/*/SKILL.md")):
    text = open(path, encoding="utf-8").read()
    m = re.search(r"^description:[ \t]*(.+?)(?=^\w+:|^---)", text, re.M | re.S)
    desc = " ".join(m.group(1).split()) if m else ""
    if not desc:
        print(f"  {path}: no description", file=sys.stderr); bad = True; continue
    if len(desc) > MAX:
        print(f"  {path}: description is {len(desc)} chars (max {MAX})", file=sys.stderr); bad = True
    if not re.search(r"[Ѐ-ӿ]", desc):
        print(f"  {path}: description has no Russian trigger phrase", file=sys.stderr); bad = True
    if "## Do NOT use when" not in text:
        print(f"  {path}: missing a '## Do NOT use when' section", file=sys.stderr); bad = True
sys.exit(1 if bad else 0)
PY

echo "== 9. P1 enforcement gates behave (A1/A2/A3) =="
# Behavioural, not structural: builds a throwaway repo and drives the real
# scripts through their real interfaces. Structure checks cannot tell you a gate
# blocks when it should, or that it stops blocking after one warning.
if [ -f scripts/test_p1_gates.sh ]; then
  if out="$(bash scripts/test_p1_gates.sh 2>&1)"; then
    ok "$(printf '%s' "$out" | tail -n 1)"
  else
    printf '%s\n' "$out" | grep '✗' >&2
    err "P1 gate tests failed (run: bash scripts/test_p1_gates.sh)"
  fi
else
  err "scripts/test_p1_gates.sh is missing"
fi

echo "== 10. P2 episodic state layer behaves (state_tools.py, Stop-gate trigger c, upgrade check) =="
if [ -f scripts/test_p2_state.sh ]; then
  if out="$(bash scripts/test_p2_state.sh 2>&1)"; then
    ok "$(printf '%s' "$out" | tail -n 1)"
  else
    printf '%s\n' "$out" | grep '✗' >&2
    err "P2 state layer tests failed (run: bash scripts/test_p2_state.sh)"
  fi
else
  err "scripts/test_p2_state.sh is missing"
fi

echo "== 11. P3 PreToolUse guard behaves (A5: raw/ mirror, tests read-only mid-fix) =="
if [ -f scripts/test_p3_guards.sh ]; then
  if out="$(bash scripts/test_p3_guards.sh 2>&1)"; then
    ok "$(printf '%s' "$out" | tail -n 1)"
  else
    printf '%s\n' "$out" | grep '✗' >&2
    err "P3 guard tests failed (run: bash scripts/test_p3_guards.sh)"
  fi
else
  err "scripts/test_p3_guards.sh is missing"
fi

echo "== 12. P4 Stop-gate trigger (d) — friction from the session transcript =="
if [ -f scripts/test_p4_friction.sh ]; then
  if out="$(bash scripts/test_p4_friction.sh 2>&1)"; then
    ok "$(printf '%s' "$out" | tail -n 1)"
  else
    printf '%s\n' "$out" | grep '✗' >&2
    err "P4 friction tests failed (run: bash scripts/test_p4_friction.sh)"
  fi
else
  err "scripts/test_p4_friction.sh is missing"
fi

echo "== 13. P4 diagram layer — state_tools add-debt, diagram_check.sh =="
if [ -f scripts/test_p4_diagrams.sh ]; then
  if out="$(bash scripts/test_p4_diagrams.sh 2>&1)"; then
    ok "$(printf '%s' "$out" | tail -n 1)"
  else
    printf '%s\n' "$out" | grep '✗' >&2
    err "P4 diagram tests failed (run: bash scripts/test_p4_diagrams.sh)"
  fi
else
  err "scripts/test_p4_diagrams.sh is missing"
fi

echo "== 13b. this repo's diagram renders show the revision their JSON pins =="
# A re-pin edited by hand left the evidence panel saying one commit while its links said another;
# re-render with archify deliver instead (Codex review, 2026-10-23).
for json in wiki/diagrams/*.architecture.json; do
  [ -f "$json" ] || continue
  html="${json%.architecture.json}.html"
  [ -f "$html" ] || { err "$html is missing (render $json with archify deliver)"; continue; }
  if msg="$(python3 -I - "$json" "$html" 2>&1 <<'PY'
import json, re, sys
pin = (json.load(open(sys.argv[1])).get("meta", {}).get("repository") or {}).get("revision")
m = re.search(r'<script id="archify-source-evidence-data" type="application/json">(.*?)</script>',
              open(sys.argv[2]).read(), re.S)
if not pin:
    sys.exit(0)
if not m:
    sys.exit("no source-evidence block")
repo = json.loads(m.group(1)).get("repository", {})
bad = []
if repo.get("revision") != pin:
    bad.append(f"revision {repo.get('revision')} != pinned {pin}")
if not pin.startswith(repo.get("shortRevision") or "-"):
    bad.append(f"shortRevision {repo.get('shortRevision')} is not {pin[:7]}")
sys.exit("; ".join(bad) or None)
PY
  )"; then
    ok "$html matches its pin"
  else
    err "$html: $msg — re-render with archify deliver"
  fi
done

echo "== 14. P5 provenance — Agent-Session trailer hook, strata_why.sh =="
if [ -f scripts/test_p5_provenance.sh ]; then
  if out="$(bash scripts/test_p5_provenance.sh 2>&1)"; then
    ok "$(printf '%s' "$out" | tail -n 1)"
  else
    printf '%s\n' "$out" | grep '✗' >&2
    err "P5 provenance tests failed (run: bash scripts/test_p5_provenance.sh)"
  fi
else
  err "scripts/test_p5_provenance.sh is missing"
fi

echo "== 15. pre-commit secret guard — patterns always run, no false alarms on ordinary code =="
if [ -f scripts/test_secrets.sh ]; then
  if out="$(bash scripts/test_secrets.sh 2>&1)"; then
    ok "$(printf '%s' "$out" | tail -n 1)"
  else
    printf '%s\n' "$out" | grep '✗' >&2
    err "secret guard tests failed (run: bash scripts/test_secrets.sh)"
  fi
else
  err "scripts/test_secrets.sh is missing"
fi

echo "== 16. context gate — asks for /strata:handoff once past the threshold =="
if [ -f scripts/test_context_gate.sh ]; then
  if out="$(bash scripts/test_context_gate.sh 2>&1)"; then
    ok "$(printf '%s' "$out" | tail -n 1)"
  else
    printf '%s\n' "$out" | grep '✗' >&2
    err "context gate tests failed (run: bash scripts/test_context_gate.sh)"
  fi
else
  err "scripts/test_context_gate.sh is missing"
fi

echo "== 16b. deepen gate — asks for /strata:deepen on build requests only =="
if [ -f scripts/test_deepen_gate.sh ]; then
  if out="$(bash scripts/test_deepen_gate.sh 2>&1)"; then
    ok "$(printf '%s' "$out" | tail -n 1)"
  else
    printf '%s\n' "$out" | grep '✗' >&2
    err "deepen gate tests failed (run: bash scripts/test_deepen_gate.sh)"
  fi
else
  err "scripts/test_deepen_gate.sh is missing"
fi

echo "== 16c. handoff — linked-worktree check and the per-checkout fallback folder =="
if [ -f scripts/test_handoff.sh ]; then
  if out="$(bash scripts/test_handoff.sh 2>&1)"; then
    ok "$(printf '%s' "$out" | tail -n 1)"
  else
    printf '%s\n' "$out" | grep '✗' >&2
    err "handoff tests failed (run: bash scripts/test_handoff.sh)"
  fi
else
  err "scripts/test_handoff.sh is missing"
fi

echo "== 17. P6 behaviour specs — requirements.py check/owed; this wiki's Requirements resolve =="
if [ -f scripts/test_p6_requirements.sh ]; then
  if out="$(bash scripts/test_p6_requirements.sh 2>&1)"; then
    ok "$(printf '%s' "$out" | tail -n 1)"
  else
    printf '%s\n' "$out" | grep '✗' >&2
    err "P6 requirements tests failed (run: bash scripts/test_p6_requirements.sh)"
  fi
else
  err "scripts/test_p6_requirements.sh is missing"
fi
# Dogfood: every test: pointer in Strata's own wiki must resolve (a promise with no test is a lie).
if out="$(python3 scripts/lib/requirements.py check --strict 2>&1)"; then
  ok "own wiki: ${out:-no Requirements sections yet}"
else
  printf '%s\n' "$out" | grep '^ERROR' >&2
  err "this repo's wiki Requirements do not check (run: python3 scripts/lib/requirements.py check)"
fi

echo "== 18. P7 review loop — REVIEW.md template, line_origin.sh, review-round cap, reviewer wiring =="
if [ -f scripts/test_p7_review.sh ]; then
  if out="$(bash scripts/test_p7_review.sh 2>&1)"; then
    ok "$(printf '%s' "$out" | tail -n 1)"
  else
    printf '%s\n' "$out" | grep '✗' >&2
    err "P7 review loop tests failed (run: bash scripts/test_p7_review.sh)"
  fi
else
  err "scripts/test_p7_review.sh is missing"
fi

echo
if [ "$fail" -eq 0 ]; then echo "✅ Strata plugin validation PASSED"; else echo "❌ validation FAILED"; fi
exit "$fail"
