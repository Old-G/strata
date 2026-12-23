#!/usr/bin/env bash
# Behavioural test for bin/strata-deepen-gate — the UserPromptSubmit hook that asks for
# /strata:deepen on messages that build or change something. Real script, no mocks.
#
# Usage: bash scripts/test_deepen_gate.sh          (exit 0 = all green)

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
GATE="$ROOT/bin/strata-deepen-gate"
pass=0; fail=0
ok()   { echo "  ✓ $1"; pass=$((pass+1)); }
bad()  { echo "  ✗ $1"; fail=$((fail+1)); }
unset STRATA_DEEPEN STRATA_DEEPEN_MIN_CHARS STRATA_DEEPEN_SKIP
# No skip file from the machine running the test: an empty one by default.
export STRATA_DEEPEN_SKIP_FILE="$(mktemp)"

# asks <name> <prompt> — the gate adds the deepen note; quiet <name> <prompt> — it adds nothing.
run() { python3 -c 'import json,sys; print(json.dumps({"session_id":"s","prompt":sys.argv[1]}))' "$1" | bash "$GATE"; }
asks()  { out="$(run "$2")"; case "$out" in *strata:deepen*) ok "$1";; *) bad "$1 (no note)";; esac; }
quiet() { out="$(run "$2")"; if [ -z "$out" ]; then ok "$1"; else bad "$1 (got a note)"; fi; }

echo "== deepen gate =="
asks  "RU build request"            "Добавь в отчёт экспорт в CSV для бухгалтерии"
asks  "EN build request"            "Add a CSV export to the report so accounting can open it"
asks  "RU 'надо чтобы' request"     "Надо, чтобы страница открывалась быстрее на телефоне"
out="$(run "Implement retries for the webhook sender with backoff")"
if python3 -c 'import json,sys; d=json.loads(sys.argv[1]); assert d["hookSpecificOutput"]["hookEventName"]=="UserPromptSubmit"' "$out" 2>/dev/null; then ok "output is UserPromptSubmit additionalContext JSON"; else bad "output shape"; fi
quiet "short reply"                 "да, делай"
quiet "slash command"               "/strata:audit please add nothing"
quiet "no build verb"               "Почему тест падает только на CI под Linux?"
quiet "empty prompt"                ""
# Questions, audits and exact specs pass untouched; a polite request and a check-then-change still ask.
quiet "RU question with a build verb"   "Где лежит код, который создаёт карточки Approve?"
quiet "EN question with a build verb"   "Is the build fixed now, or do we still need to change the config?"
quiet "question word first, tail text"  "Что мы решили по роутеру? Почини ничего не надо, просто напомни."
quiet "RU check and write the summary"  "проверь, что сделано по DEV-123, и напиши итог"
quiet "EN read-only audit"              "READ-ONLY audit of the hooks. Write the findings to /tmp/x.md"
quiet "RU audit"                        "Сделай аудит хуков, ничего не меняй, напиши отчёт"
quiet "exact spec"                      "Add the column exactly as specified in the ticket, no extra fields"
asks  "polite request ending in ?"      "Could you add a CSV export to the report for accounting?"
asks  "check, then change"              "Check the retry logic and fix the backoff so it caps at 30s"
asks  "RU check, then change"           "Проверь экспорт и исправь формат даты в CSV для бухгалтерии"
# An exemption is about the requested action: audit / exact-copy words inside a build request, or a
# question / check that only opens the message, do not hide the change it asks for.
asks  "build an audit log"              "Add an audit log for failed admin sign-ins"
asks  "RU build an audit log"           "Добавь аудит-лог неудачных входов администраторов"
asks  "build a read-only mode"          "Implement a read-only mode for guest accounts"
asks  "a constraint is not an audit"    "Add an index to the orders table, do not change the API"
asks  "exact text inside the feature"   "Add a button that copies the exact text of the invoice"
asks  "RU verbatim inside the feature"  "Добавь экспорт, который дословно копирует текст договора"
asks  "exact spec, then more work"      "Rename the column exactly as specified. Also improve the import so large files work"
asks  "question followed by implementation" "Where is the export endpoint? Add pagination there so we can handle large reports."
asks  "RU question, then implementation" "Где лежит экспорт? Добавь туда постраничную выдачу для больших отчётов"
asks  "question, then a polite request" "Where is the export endpoint? Could you add pagination there?"
asks  "question, then what it should do" "What does the export do now? It should support large reports."
asks  "check then improve"              "Check the export handler and improve how it deals with large reports"
asks  "RU check then improve"           "Проверь экспорт и улучши работу с большими отчётами"
asks  "check, then create"              "Review the login page, then create a reset-password form for it"
asks  "audit, then fix"                 "Audit the hooks and fix the ones that fail on Linux"
asks  "check, then a new sentence"      "Check the export handler. Add pagination for large reports."
quiet "audit as the object"             "Make a read-only audit of the hooks and write a short summary"
quiet "RU audit mid-sentence"          "Супер, а сейчас сделай полный аудит системы, хочу понять, что лишнее"
quiet "RU want-an-audit"                "Надо, чтобы ты сделал аудит безопасности проекта"
quiet "RU run an audit"                 "Проведи аудит хуков и напиши краткий отчёт"
quiet "check, then create the report"   "Review the login flow and create a list of problems you find"
quiet "check whether to change"         "Check whether we should add retries to the webhook sender"
quiet "question, then background"       "Is the export fixed? The fix was merged yesterday evening."
quiet "nothing-changes rule wins"       "Do not change anything. Create a proposal for the export page"
quiet "exact wording as the spec"       "Change the banner to this exact text: Sale ends on Friday"
quiet "RU exact spec"                   "Сделай страницу ровно так, как в макете, ничего не добавляй"
# Machine messages: a harness notice and a relayed message pass, the same words typed by a person do not.
quiet "harness tag notice"          "<task-notification> <task-id>b1</task-id> <summary>Background command \"fix the build\" completed</summary>"
asks  "a tag later in the text"     "Add a CSV export to the <report> page so accounting can open it"
printf '# relays from another chat\nRelay · a message from thread \n(\n' > "$STRATA_DEEPEN_SKIP_FILE"
quiet "skip-file pattern"           "Relay · a message from thread app/chat-1: add a CSV export to the report"
asks  "skip-file matches only the start" "Add a CSV export, then Relay · a message from thread app/chat-1"
asks  "bad regex line is ignored"   "Добавь в отчёт экспорт в CSV для бухгалтерии"
printf 'Relay{4294967296}\nRelay · a message from thread \n' > "$STRATA_DEEPEN_SKIP_FILE"
asks  "an overflowing pattern is ignored alone" "Добавь в отчёт экспорт в CSV для бухгалтерии"
quiet "the next pattern still applies" "Relay · a message from thread app/chat-1: add a CSV export to the report"
printf 'R\xe9lay \n' > "$STRATA_DEEPEN_SKIP_FILE"
asks  "a non-UTF-8 skip file keeps the gate on" "Add a CSV export to the report for accounting"
printf '\xef\xbb\xbfBOM relay: \n' > "$STRATA_DEEPEN_SKIP_FILE"
quiet "a BOM does not break the first pattern" "BOM relay: add a CSV export to the report"
asks  "a pasted HTML tag first is still a person" "<div> on the report page — add a CSV export button there"
asks  "a custom element first is still a person" "<report-table> on the report page — add a CSV export button there"
quiet "system-reminder notice"      "<system-reminder>Background agent \"fix the build\" finished</system-reminder>"
quiet "local command output"        "<local-command-stdout>Added 3 files, fix applied to the build</local-command-stdout>"
: > "$STRATA_DEEPEN_SKIP_FILE"
xdg="$(mktemp -d)"; mkdir -p "$xdg/strata"; echo 'XDG relay: ' > "$xdg/strata/deepen-skip"
out="$(unset STRATA_DEEPEN_SKIP_FILE; XDG_CONFIG_HOME="$xdg" run "XDG relay: add a CSV export to the report")"; rm -rf "$xdg"
if [ -z "$out" ]; then ok "default skip file under XDG_CONFIG_HOME"; else bad "default skip file under XDG_CONFIG_HOME"; fi
out="$(STRATA_DEEPEN_SKIP='Bot says: ' run "Bot says: please add a CSV export to the report")"
if [ -z "$out" ]; then ok "STRATA_DEEPEN_SKIP pattern"; else bad "STRATA_DEEPEN_SKIP pattern"; fi
rm -f "$STRATA_DEEPEN_SKIP_FILE"
STRATA_DEEPEN=0 asks_off="$(STRATA_DEEPEN=0 run "Добавь в отчёт экспорт в CSV для бухгалтерии")"
if [ -z "$asks_off" ]; then ok "STRATA_DEEPEN=0 disables"; else bad "STRATA_DEEPEN=0 disables"; fi
bad_json="$(printf 'not json' | bash "$GATE"; echo "exit=$?")"
if [ "$bad_json" = "exit=0" ]; then ok "fails open on bad input"; else bad "fails open on bad input (got '$bad_json')"; fi

shadow="$(mktemp -d)"; echo 'raise SystemExit("shadowed")' > "$shadow/json.py"
out="$(cd "$shadow" && printf '{"prompt":"Add a CSV export to the report for accounting"}' | bash "$GATE")"; rm -rf "$shadow"
case "$out" in *strata:deepen*) ok "a json.py in the project dir does not run (python3 -I)";; *) bad "module shadowing from the project dir";; esac

# The gate runs from ~/.claude/settings.json in every project, also where the plugin is not enabled and
# the skill is not loaded: the note must point at the skill file so the pass can be followed by hand.
out="$(run "Add a CSV export to the report so accounting can open it")"
case "$out" in *"$ROOT/skills/deepen/SKILL.md"*) ok "note names the skill file as a fallback";; *) bad "no SKILL.md fallback in the note";; esac

# The gate already ran the pass; /strata:feature must reuse it, not run it (and its range subagents) again.
if grep -qi "already ran" "$ROOT/skills/feature/SKILL.md" && grep -qi "reuse" "$ROOT/skills/feature/SKILL.md"; then
  ok "feature reuses a deepen pass already run this session"
else bad "feature runs deepen again after the gate"; fi

echo "Deepen gate: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
