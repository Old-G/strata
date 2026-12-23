---
title: Operational Log
type: index
created: 2026-08-15
updated: 2026-08-15
---

# Log — operational journal

Append-only record of every wiki operation: `ingest`, `query`, and `lint`. Newest
entries at the bottom. This is how we trace what the AI knew and when, and where `lint`
findings go.

**Format** — one line per operation:

```
[YYYY-MM-DDTHH:MM:SSZ] <op> <target> → <result>
```

- `ingest raw/<file>.md → created/updated: <page list>`
- `query "<question>" → answered from: <pages>` (note any raw/ fallback = incomplete ingest)
- `lint → <N> findings: <one-line summary>` followed by an indented list of findings

Never auto-fix during `lint`; only record what was found. See `wiki/WIKI.md` for the
full protocol.

---

[2026-08-14T21:46:52Z] bootstrap → created wiki skeleton: index.md, overview.md, glossary.md, log.md (sources/, entities/, decisions/ empty, awaiting first ingest)

## 2026-08-14T21:41:44Z auto-mirror

- pending_ingest: docs/superpowers/specs/2026-06-25-ai-led-onboarding-design.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-08-14T21:41:44Z auto-mirror

- pending_ingest: docs/superpowers/specs/2026-07-21-adaptive-ceremony-design.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-08-14T21:41:44Z auto-mirror

- pending_ingest: docs/superpowers/specs/2026-08-14-vnext-brief.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-08-14T21:41:44Z auto-mirror

- pending_ingest: docs/superpowers/plans/2026-06-25-ai-led-onboarding.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-08-14T21:41:44Z auto-mirror

- pending_ingest: docs/superpowers/plans/2026-07-21-adaptive-ceremony.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-08-14T21:46:52Z ingest

[2026-08-14T21:46:52Z] ingest raw/superpowers/specs/2026-08-14-vnext-brief.md → created: sources/vnext-brief.md; entities/{enforcement-layer, stop-gate, commit-gate, session-start-injection, pending-ingest-marker, raw-mirror-hook, native-invocation, hq-mode, gardener, executable-wiki, career-ledger, ablate, session-reflector, agent-teams, wiki-emit}.md; decisions/{adr-1-deterministic-enforcement, adr-2-native-invocation, adr-3-hq-nested-layout, adr-4-stop-gate-session-scope}.md; updated: index.md, overview.md, glossary.md — retires the marker for docs/superpowers/specs/2026-08-14-vnext-brief.md
- Bootstrap note: this repo shipped the wiki pipeline as a template without running it on itself; wiki/ + raw/ created here from templates/core on 2026-08-15.
- Open: 4 mirrored sources remain un-ingested (2 specs + 2 plans from 2026-06/07) — genuine backlog, not silently cleared.
- Resolved this session: OQ#1 (ADR #4), OQ#5 (ADR #2). OQ#2 was already answered by the brief itself (ADR #3).

## 2026-08-14T21:50:29Z auto-mirror

- pending_ingest: docs/superpowers/plans/2026-08-15-p1-enforce-route-plan.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-08-14T22:16:37Z ingest — P1 shipped (v0.4.0)

[2026-08-14T22:16:37Z] ingest raw/superpowers/plans/2026-08-15-p1-enforce-route-plan.md → created: sources/p1-enforce-route-plan.md; updated: index.md, entities/{stop-gate, commit-gate, session-start-injection, native-invocation, enforcement-layer, pending-ingest-marker, raw-mirror-hook}.md (planned → shipped, with measured evidence)
[2026-08-14T22:16:37Z] ingest raw/superpowers/specs/2026-06-25-ai-led-onboarding-design.md → created: sources/ai-led-onboarding-design.md
[2026-08-14T22:16:37Z] ingest raw/superpowers/specs/2026-07-21-adaptive-ceremony-design.md → created: sources/adaptive-ceremony-design.md
[2026-08-14T22:16:37Z] ingest raw/superpowers/plans/2026-06-25-ai-led-onboarding.md → created: sources/ai-led-onboarding-plan.md
[2026-08-14T22:16:37Z] ingest raw/superpowers/plans/2026-07-21-adaptive-ceremony.md → created: sources/adaptive-ceremony-plan.md
- Backlog cleared: all 5 mirrored sources now have source pages; the un-ingested note in index.md is retired.
- Defect fixed during this work: sync_raw_mirror.sh had gone blind to every doc it had ever ingested once (marker written only if the string had never appeared). Found by dogfooding, covered by scripts/test_p1_gates.sh.
- Contradiction fixed in wiki: entities/pending-ingest-marker.md still described the old, broken idempotency rule.

## 2026-08-14T22:17:50Z gotcha

- `git restore --staged --worktree <path>` DELETES an untracked-but-staged file — there is no HEAD version to restore from. Hit while cleaning up a negative-control test; wiki/log.md was recovered from the dangling blob left by `git add`. Use `git reset -- <path>` (unstage only) or edit the file directly.

## 2026-09-01T14:29:02Z auto-mirror

- pending_ingest: docs/superpowers/specs/2026-09-01-episodic-state-layer.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-09-01T14:48:23Z lint

- errors: 3, warnings: 24

  - ❌ wiki/index.md: references missing file: decisions/adr-<n>-<slug>.md
  - ❌ wiki/index.md: references missing file: entities/<slug>.md
  - ❌ wiki/index.md: references missing file: entities/analysis-<slug>.md
  - ⚠️  wiki/entities/ablate.md: not listed in wiki/index.md (rel: entities/ablate.md)
  - ⚠️  wiki/entities/agent-teams.md: not listed in wiki/index.md (rel: entities/agent-teams.md)
  - ⚠️  wiki/entities/branch-state.md: not listed in wiki/index.md (rel: entities/branch-state.md)
  - ⚠️  wiki/entities/career-ledger.md: not listed in wiki/index.md (rel: entities/career-ledger.md)
  - ⚠️  wiki/entities/commit-gate.md: not listed in wiki/index.md (rel: entities/commit-gate.md)
  - ⚠️  wiki/entities/enforcement-layer.md: not listed in wiki/index.md (rel: entities/enforcement-layer.md)
  - ⚠️  wiki/entities/executable-wiki.md: not listed in wiki/index.md (rel: entities/executable-wiki.md)
  - ⚠️  wiki/entities/gardener.md: not listed in wiki/index.md (rel: entities/gardener.md)
  - ⚠️  wiki/entities/hq-mode.md: not listed in wiki/index.md (rel: entities/hq-mode.md)
  - ⚠️  wiki/entities/native-invocation.md: not listed in wiki/index.md (rel: entities/native-invocation.md)
  - ⚠️  wiki/entities/pending-ingest-marker.md: not listed in wiki/index.md (rel: entities/pending-ingest-marker.md)
  - ⚠️  wiki/entities/raw-mirror-hook.md: not listed in wiki/index.md (rel: entities/raw-mirror-hook.md)
  - ⚠️  wiki/entities/session-reflector.md: not listed in wiki/index.md (rel: entities/session-reflector.md)
  - ⚠️  wiki/entities/session-start-injection.md: not listed in wiki/index.md (rel: entities/session-start-injection.md)
  - ⚠️  wiki/entities/stop-gate.md: not listed in wiki/index.md (rel: entities/stop-gate.md)
  - ⚠️  wiki/entities/upgrade-path.md: not listed in wiki/index.md (rel: entities/upgrade-path.md)
  - ⚠️  wiki/entities/wiki-emit.md: not listed in wiki/index.md (rel: entities/wiki-emit.md)
  - ⚠️  wiki/sources/adaptive-ceremony-design.md: not listed in wiki/index.md (rel: sources/adaptive-ceremony-design.md)
  - ⚠️  wiki/sources/adaptive-ceremony-plan.md: not listed in wiki/index.md (rel: sources/adaptive-ceremony-plan.md)
  - ⚠️  wiki/sources/ai-led-onboarding-design.md: not listed in wiki/index.md (rel: sources/ai-led-onboarding-design.md)
  - ⚠️  wiki/sources/ai-led-onboarding-plan.md: not listed in wiki/index.md (rel: sources/ai-led-onboarding-plan.md)
  - ⚠️  wiki/sources/episodic-state-layer.md: not listed in wiki/index.md (rel: sources/episodic-state-layer.md)
  - ⚠️  wiki/sources/p1-enforce-route-plan.md: not listed in wiki/index.md (rel: sources/p1-enforce-route-plan.md)
  - ⚠️  wiki/sources/vnext-brief.md: not listed in wiki/index.md (rel: sources/vnext-brief.md)

## 2026-09-01T14:49:51Z ingest — P2 shipped (v0.5.0)

[2026-09-01T14:49:51Z] ingest raw/superpowers/specs/2026-09-01-episodic-state-layer.md → created: sources/episodic-state-layer.md; entities/{branch-state, upgrade-path}.md; decisions/adr-5-episodic-state-branch-scoped.md; updated: index.md, overview.md, entities/{stop-gate, session-start-injection, enforcement-layer, session-reflector}.md — retires the marker for docs/superpowers/specs/2026-09-01-episodic-state-layer.md
- Shipped: `scripts/lib/state_tools.py` (schema+validator+CLI) · Stop-gate trigger (c) · SessionStart branch-state summary + version nudge · `/strata:upgrade` (`skills/upgrade/`, `scripts/strata_upgrade_check.sh`) · `light-finish`/`audit` updated · `.gitignore` carve-out (`.strata/*` + `!.strata/state/`) · `bash scripts/test_p2_state.sh` (25/25 green) · version 0.4.0 → 0.5.0.
- Gotcha confirmed during this work: a blanket `.strata/` gitignore line blocks git from descending into the directory at all, so a later `!.strata/state/` negation would silently have no effect — must use `.strata/*` + `!.strata/state/` instead. Verified with `git check-ignore` on both sub-paths.
- Pre-existing defect found, NOT fixed (out of this scope): `wiki/scripts/lint.py`'s "linked from index.md" check flags every single entity/source page as unlisted, even ones plainly listed in `index.md` — reproduced against the pristine pre-P2 tree via `git archive HEAD`, so it predates this work. Worth its own audit finding.

## 2026-09-01T15:02:22Z fix — wiki/scripts/lint.py index-membership check

Corrects the previous entry's "NOT fixed (out of this scope)" note — user asked to fix before merge.
- Root cause: `_read_index_state()` only recognized markdown `[text](path)` links and backtick
  paths as "listed in index.md", never the `[[slug]]` wikilink syntax index.md's own convention
  note declares as canonical and `check_wikilinks`/`check_orphans` already treat as such —
  two inconsistent membership rules in the same file. Fixed by parsing `[[slug]]` in
  `_read_index_state` too, resolved against the real `entities/decisions/sources/sessions` file
  set (same `known_slugs`-style lookup already used elsewhere in the script).
- Second bug, same function: `_INDEX_BACKTICK_RE` matched documentation placeholders like
  a backtick-wrapped `entities/<slug>.md` (angle brackets, not real filenames) as if they were
  real references, producing 3 "references missing file" errors. Fixed by excluding `<`/`>`
  from the backtick-path character class.
- verify: `python3 wiki/scripts/lint.py --no-log` now reports 0 errors, 0 warnings (was 3
  errors + 21 warnings, reproduced identically against the pristine pre-P2 tree via
  `git archive HEAD`, so the bug predated P2 entirely). Mirrored to
  `templates/core/wiki/scripts/lint.py` (was byte-identical to the root copy; kept that way).

## 2026-09-01T15:13:55Z fix — CI failure + real-world multi-path marker bug

GitHub Actions caught what local runs missed. Two fixes:
- scripts/lib/pending_ingest.sh: the retirement regex only matched the FIRST raw/ path
  after the word "ingest" — an ingest line listing several paths at once
  ("ingest raw/A, raw/B -> created: ...") only ever retired the first. Found by testing
  /strata:upgrade against a real external project's 338KB wiki/log.md: 325 markers looked
  outstanding under the fixed-once bug from v0.4.0; the true number was near zero once this
  second retirement bug was also fixed. Regression test added to test_p1_gates.sh (29/29 now).
- scripts/test_p2_state.sh hardcoded the git branch name as "main" without pinning it —
  passed locally (this machine's `init.defaultBranch` happens to be main) and failed on
  GitHub's runner (defaults to master), because the Stop gate resolves the REAL current
  branch at runtime and a name mismatch is a silent miss, not an error. Fixed with an
  explicit `git checkout -b main` right after `git init` in the fixture, verified by
  reproducing the failure locally with `git config --global init.defaultBranch master`.
- verify: `bash scripts/validate.sh` green (29 P1 + 25 P2 assertions); CI run
  https://github.com/Old-G/strata/actions confirms green after push.

## 2026-09-01T15:27:37Z fix — /strata:upgrade must not blind-overwrite a STALE file

Real-world dry run against a real external project (325-marker false backlog investigation
also happened this session) almost overwrote its check_secrets.sh: STALE verdict, but the
diff was the template PLUS ~80 lines of a genuine PII guard + documented AWS-placeholder
exception, not drift behind. skills/upgrade/SKILL.md Step 3 now requires reading the diff:
template-only new lines -> copy; local-only lines present -> stop and surface to the human.
No code change (upgrade is instructions-driven, not a script for this part) — documented in
the skill itself and wiki/entities/upgrade-path.md.

## 2026-09-01T17:09:26Z lint

- errors: 0, warnings: 0

## 2026-09-01T17:25:00Z feat — version stamp readable from inside a session

- Question that started it: "how do I check the plugin updated and that THIS chat is using it?"
  Nothing answered it from inside a session. `.strata/version` is the *repo* stamp (copied
  `scripts/**`), and [[session-start-injection]]'s nudge speaks only on mismatch — its silence
  means "agree" OR "no `.strata/version`" OR "no `CLAUDE_PLUGIN_ROOT`", three states one quiet.
  The version was only recoverable by comparing cached release dirs on disk (0.5.0 pinned by
  `skills/upgrade/` existing there and not in 0.3.1/0.4.0) — a method that dies on the first
  release shipping no new skill.
- Shipped: version stamp in `skills/using-strata/SKILL.md` description (the one plugin-side
  surface reaching context with no invocation, no shell, and no adopted repo — plus EN+RU
  triggers so the question routes here) and in its body · `scripts/validate.sh` §2c: `plugin.json`
  is the single source, checked against `marketplace.json`, both `using-strata` stamps and
  `CLAUDE.md`; compares EVERY `vX.Y.Z` token per file and fails on missing, not only stale.
- New page: [[version-stamp]] (+ index row). CHANGELOG `[Unreleased]`.
- Verify: RED first (guard named exactly the 2 absent stamps, stayed silent on the 2 that already
  agreed) → GREEN → 5 mutations / 5 killed, each with its evidence grepped before the run and each
  restore diffed against the pre-mutation backup → `bash scripts/validate.sh` PASSED (29 P1 + 25 P2)
  · `bash scripts/test_install.sh` PASSED · `wiki/scripts/lint.py` 0 errors, 0 warnings.

## 2026-09-01T17:09:53Z lint

- errors: 0, warnings: 0

## 2026-09-01T17:41:48Z lint

- errors: 0, warnings: 0

## 2026-09-01T17:42:25Z lint

- errors: 0, warnings: 0

## 2026-09-01T17:50:00Z release — v0.6.0 (the bump that delivers the stamp)

- Version 0.5.0 → 0.6.0 across the four enforced stamps (`plugin.json` source · `marketplace.json` ·
  `using-strata` description + body · `CLAUDE.md` status line) and `CHANGELOG.md` `[Unreleased]` →
  `[0.6.0]`. 🔴 The bump is the *point*, not the paperwork: measured today, the plugin cache is keyed
  by the version string, so yesterday's `9fe528a` sat on `main` and in the marketplace clone while
  `installed_plugins.json` still held `gitCommitSha 3c6d90d` under the same `0.5.0` directory — whose
  `using-strata/SKILL.md` had no stamp at all. `/plugin update` reported success and copied nothing,
  because there was no new version directory to create. A change that must reach sessions is shipped
  when the version is bumped, not when it lands on `main`. Recorded in [[version-stamp]].
- Positive control on the guard, not just a green run: reverting the `CLAUDE.md` stamp alone (half-bump)
  turned §2c red with the exact message `CLAUDE.md: stamped v0.5.0, plugin.json says v0.6.0`, exit 1;
  restored, exit 0. validate.sh PASSED (29 P1 + 25 P2) · test_install.sh PASSED · wiki lint 0/0.

## 2026-09-01T17:42:46Z lint

- errors: 0, warnings: 0

## 2026-09-01T19:29:33Z lint

- errors: 0, warnings: 0

## 2026-09-01T19:35:00Z fix — AHEAD verdict, v0.6.1

- 🔴 `strata_upgrade_check.sh` нельзя было удовлетворить: репозиторий, намеренно расширивший
  поставляемый скрипт, получал `STALE` на каждом прогоне и EXIT=1 навсегда — узор F4, сторож,
  которого нельзя удовлетворить, перестают читать. Замер на app-a: `check_secrets.sh` там равен
  шаблону ПЛЮС 59 строк (гвард на телефоны гостей, исключение AWS-плейсхолдера). Четвёртый вердикт
  `AHEAD` решает НАПРАВЛЕНИЕ различия в скрипте, а не просьбой к человеку диффать каждый файл: если
  ни одной строки шаблона не отсутствует у установленного файла — копировать нечего, печатаем и не
  валим гейт. Настоящая эволюция шаблона всегда оставляет строку, которой у установленного нет,
  поэтому подлинный `STALE` не может быть принят за `AHEAD`; переставленные строки дадут ложный
  `STALE` — безопасная сторона ошибки. Записано в [[upgrade-path]].
- 🔵 `diff | grep` для решения направления НЕ годится: `pipefail` включён, а `diff` возвращает 1 при
  любом различии и отравляет статус пайплайна независимо от того, что нашёл grep. Дифф сначала
  кладётся в переменную. Это не догадка — мутация M3 (вернуть прямой пайплайн) красит два теста.
- RED-прогон дал 2 падения при уже зелёном контроле «both-diverged stays STALE» (он и обязан был
  остаться зелёным). 4 мутации, 4 убиты: перевёрнутое направление · `AHEAD` снова валит гейт ·
  снятый обход pipefail · снесённая ветка STALE. Файл побайтно восстановлен из бэкапа «до».
- validate.sh PASSED (29 P1 + 28 P2, было 25) · test_install.sh PASSED · wiki lint 0/0.

## 2026-09-01T19:29:52Z lint

- errors: 0, warnings: 0

## 2026-09-01T20:33:31Z auto-mirror

- pending_ingest: docs/superpowers/specs/2026-09-01-sdlc-right-side.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-09-01T20:34:32Z auto-mirror

- pending_ingest: docs/superpowers/plans/2026-09-01-sdlc-right-side-plan.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-09-01T20:35:33Z ingest — P3 spec + plan (right side of the loop)

[2026-09-01T20:35:33Z] ingest raw/superpowers/specs/2026-09-01-sdlc-right-side.md → created: sources/sdlc-right-side.md; updated: index.md, overview.md — retires the marker for docs/superpowers/specs/2026-09-01-sdlc-right-side.md
[2026-09-01T20:35:33Z] ingest raw/superpowers/plans/2026-09-01-sdlc-right-side-plan.md → covered by sources/sdlc-right-side.md (spec and plan share one source page, as p1-enforce-route-plan did) — retires the marker for docs/superpowers/plans/2026-09-01-sdlc-right-side-plan.md
- Source: Anthropic's "AI-Native SDLC playbook" (2026-08-21). Verdict recorded: independent confirmation of ADR #1; gaps are all right of Build — routing evals (claude plugin eval is already in the CLI), PreToolUse guards (none shipped today), diff-vs-plan review at light-finish.
- Decisions D1–D4 are settled in the spec so the implementing session does not re-litigate; the playbook's org structure (roles, intent.md stage) is explicitly rejected — mechanisms only.
- Next: a fresh session executes the plan on a branch; version target 0.7.0.

## 2026-09-02T06:55:15Z branch close — P3 shipped (v0.7.0), right side of the loop

Branch strata/p3-right-side, closed through the light-finish step 2 that this very branch adds.
Spec/plan: docs/superpowers/{specs,plans}/2026-09-01-sdlc-right-side*.md · sources/sdlc-right-side.md

### Shipped
- E1 routing evals: evals/routing_cases.py generates 34 cases (13 skills x EN+RU verbatim from
  their own descriptions, + 8 borderline negatives for the confusable pairs);
  scripts/test_routing_evals.sh runs them headless; validate.sh §11 keeps the list honest;
  .github/workflows/routing-evals.yml runs them on any routing-surface change and weekly.
- A5 PreToolUse guard: templates/core/scripts/hooks/strata_pre_tool_guard.sh — refuses writes
  under raw/ (escape STRATA_ALLOW_RAW_EDIT=1) and to test files while .strata/guard-tests exists;
  exit 2 with the reason, fails open, 27ms. scripts/test_p3_guards.sh = validate.sh §12, 24/24.
- R1 diff review: agents/strata-diff-review.md + light-finish step 2 + second-occurrence rule.
- Toggle lifecycle in feature/refactor/SessionStart; adopt+init copy lists; 0.6.1 -> 0.7.0.

### The dogfood run found two Important things, both fixed before this commit
1. compliance (spec D2 <-> strata_pre_tool_guard.sh): rule (b) had narrowed the spec's `*_test.*`
   to `*_test.py|*_test.go`, so foo_test.dart / .ts / .rb / .rs slipped through with the toggle
   set — verified in a fixture. Widened to the spec's pattern; two cases added (24 assertions now).
2. security-lite (test_routing_evals.sh): case prompts were spliced INTO a `bash -c` script via
   `xargs -I{}`, so `$(...)` inside a prompt executed. Prompts are repo-controlled, but CI runs
   this on every PR touching skills/**. Now passed as argv (`bash -c '... "$1"' _ {}`); proved
   literal with a hostile test string.
   Nits also taken: STRATA_EVAL_MODEL never reached the xargs children (bash arrays don't export);
   no spend cap (--max-budget-usd, per run, feature-detected); CHANGELOG date corrected to 09-02.
   Nits declined with reason: validate.sh §11's per-skill grep is redundant with --check (belt and
   braces); CI's claude-code install left unpinned until a routing regression is traced to it.

### Gotchas (first occurrence each — second-occurrence grep over this log returned 0 for all)
- The eval runner's v1 counted API rate-limit failures as routing misses: a RUNS=3 PARALLEL=8 pass
  showed 13 cases at 0.00 with nothing fired; every one routed correctly when re-run alone. An eval
  that cannot tell 'the model chose wrong' from 'the API said no' is worse than no eval. Three
  verdicts now: OK / routing miss (exit 1) / inconclusive (exit 2), with the CLI's own words shown.
- macOS mktemp paths are symlinked (/var -> /private/var) while git rev-parse reports the physical
  root, so an absolute path under raw/ slipped past the guard until the dir part was resolved with
  `pwd -P`. Caught by the test, not by reasoning.
- The EN trigger-phrase regex read the apostrophe in "repo's" as an opening quote and produced a
  nonsense case; quotes now count only when not glued to a word.
- `claude plugin eval` prints 'currently in early access' for both init and run on this account and
  creates nothing — the plan had assumed it was available (D1 amended to headless `claude -p`;
  the JSON shape still converts to native cases unchanged when it opens up).
- v0.6.0 improved templates/core/scripts/strata_upgrade_check.sh (AHEAD verdict) but never
  re-mirrored it to scripts/ — this repo's own copy of the re-sync checker was itself out of sync.
  Re-mirrored here. A validate.sh parity check over templates/core/scripts/** <-> scripts/** would
  have caught it: candidate follow-up.
- Unplanned but right: lib/state_tools.py added to the adopt/init copy lists. P2's state layer was
  never delivered to adopted repos by a first-time install, only by /strata:upgrade.

### Evidence, including what is NOT proven
- validate.sh §1-§12 PASSED: P1 29/29, P2 28/28, P3 24/24, version stamps agree, wiki lint 0/0.
- Routing: a full RUNS=1 pass scored 34/34 at 1.00, including all 8 negatives. The authoritative
  RUNS=3 gate is NOT met — it stopped at 6/34 conclusive (adopt, audit, autoplan x EN+RU, all 1.00)
  and 28 inconclusive: the org hit its monthly spend limit mid-run. This is a billing state, not a
  routing result, and the runner reported it as such rather than as failure — the exact behaviour
  the v1 bug taught. Re-run when the limit resets: RUNS=3 PARALLEL=2 bash scripts/test_routing_evals.sh
- CI: routing-evals.yml will run red on the first push until `gh secret set ANTHROPIC_API_KEY` is
  done — deliberate, per the spec: a skipped eval must never look green.

## 2026-09-02T07:11:48Z fix — routing evals leave CI, stay a local command

Removed .github/workflows/routing-evals.yml, shipped hours earlier in v0.7.0.
- Why: it costs API calls on every push touching skills/**, and it went red immediately on a
  missing ANTHROPIC_API_KEY secret. Failing loudly on a missing key is the right behaviour for
  a paid eval (a skipped eval must not look green) — but wiring a paid job into CI at all was
  a decision about the owner's money, and it was made without asking. In a solo repo it leaves
  a permanently red check that only the owner can turn green: by Strata's own standard
  (v0.6.1, AHEAD verdict) a gate nobody can satisfy is a gate nobody reads.
- What survives: validate.sh §11, which is free and offline — the case list must stay current
  against skills/*/SKILL.md and cover every skill, so a skill added without cases or a trigger
  phrase edited without regenerating still fails in normal CI. Only the paid RUN moved out.
- How to run it now: RUNS=3 bash scripts/test_routing_evals.sh (documented in CONTRIBUTING.md,
  CLAUDE.md commands block, and entities/routing-evals.md).
- The dated spec/plan under docs/superpowers/ still describe the CI job as planned; they are
  historical records of what was decided that day and are left untouched. This entry is the
  correction, per the append-only convention of this log.

## 2026-09-02T07:59:45Z removed — the routing-eval suite, same day it shipped

Deleted evals/, scripts/test_routing_evals.sh, validate.sh §11 (guard check renumbered §12 -> §11),
entities/routing-evals.md and every link to it. Owner's call, and the right one.
- What it was for: proving a trigger phrase actually fires its skill — the one layer of Strata
  that had no test, since validate.sh §8 only checks that a description CONTAINS the phrases.
- Why it went: the harness needed two fixes to ITSELF in one day. v1 filed API rate limits as
  routing misses (13 false alarms). v2 then filed real misses as API failures — because
  --allowedTools Skill makes every other tool call land in the stream as "is_error":true, and
  that token was in the transient-error pattern. Verified on routing-feature-neg-refactor:
  no Skill call, one denied Bash call, subtype error_max_turns, empty stderr — a miss, filed
  as inconclusive. v1 raised false alarms; v2 HID real misses, which is worse.
- Total yield across all of it: one finding — the placeholder phrase 'build X' routed to
  superpowers:brainstorming in 1 of 3 runs instead of strata:feature. Real, but about a phrase
  no human types, and discoverable in two minutes by hand.
- The principle it violated is Strata's own ([[ablate]]): machinery whose upkeep exceeds its
  yield gets deleted. 250 lines and a per-run API cost, to learn one thing about a stub phrase.
- What replaced it: nothing. Routing is checked by saying the phrase in a fresh session.
  The finding it produced is real and stands on its own — skill routing is a SHARED surface:
  every enabled plugin competes for the same words, and superpowers' 'brainstorming' claims
  'creating features, building components' by design. That is a configuration question
  (which plugins are enabled where), not a testing question.

## 2026-09-12T19:47:35Z auto-mirror

- pending_ingest: docs/superpowers/specs/2026-09-12-p4-field-patterns.md (mirrored docs/ -> raw/, ingest still owed)

[2026-09-12T19:50:22Z] ingest raw/superpowers/specs/2026-09-12-p4-field-patterns.md → created: sources/p4-field-patterns.md; entities/{friction-capture, diagram-layer}.md; updated: index.md, overview.md, glossary.md, entities/{session-reflector, executable-wiki}.md — retires the marker for docs/superpowers/specs/2026-09-12-p4-field-patterns.md

## 2026-09-12T21:14:38Z auto-mirror

- pending_ingest: docs/superpowers/plans/2026-09-12-p4-field-patterns-plan.md (mirrored docs/ -> raw/, ingest still owed)
[2026-09-12T21:15:53Z] ingest raw/superpowers/plans/2026-09-12-p4-field-patterns-plan.md → covered by sources/p4-field-patterns.md (spec and plan share one source page, as sdlc-right-side did); status → approved, in progress — retires the marker for docs/superpowers/plans/2026-09-12-p4-field-patterns-plan.md

## 2026-09-12T21:44:34Z lint

- errors: 0, warnings: 0

## 2026-09-12T21:47:56Z branch close — P4 shipped (v0.8.0), friction · diagram layer · promotion ladder

Branch strata/p4-field-patterns, spec docs/superpowers/specs/2026-09-12-p4-field-patterns.md, plan
docs/superpowers/plans/2026-09-12-p4-field-patterns-plan.md. Validate §1–§13 green (P1 29 · P2 28 · P3 24 ·
P4 friction 24 · P4 diagrams 14); wiki lint 0/0; both manifests 0.8.0.

### Shipped
- Stop-gate trigger (d): friction from the session transcript — interrupts / denials / tool errors, thresholds
  1/2/8 via STRATA_FRICTION_*, one block per session, satisfied by a gotchas entry or a gotcha:/no-gotcha: line.
- Diagram layer: wiki/diagrams/ (canonical Archify JSON + one HTML), state_tools.py add-debt, diagram_check.sh
  (pinned paths ∩ changes since the pinned revision + re-pin-to-HEAD archify validate), light-finish step 5 and
  audit Phase 2 item 6, onboard/init/adopt, gitignore for history HTML, SAR/PROJECT_PATTERN drop text-diagram DSLs,
  Archify declared in reference/tool-integration.md. First diagram: wiki/diagrams/system (12 nodes, 11 edges,
  3 boundaries, 3 views, 13 pins at 2d41399); first render, so no history snapshot and no compare summary yet.
- WIKI.md promotion ladder; tool-integration names Claude Code auto memory as the third memory.
- Deferred with a paragraph each: recall counts (gardener), owned-region CLAUDE.md markers (upgrade-path).

### Decisions (folded from the branch state, all reviewed)
- Friction pass = one fixed-string grep (interrupt marker + is_error) under LC_ALL=C, counts over the candidates;
  a denial is an is_error result and is subtracted from errors. Measured +≈90 ms on 5 MB; the spec's ≤50 ms
  aspiration is NOT met with BSD grep — recorded, not hidden.
- diagram_check.sh diffs since the diagram's pinned revision (ancestor of HEAD), else the merge-base window —
  the merge-base window flagged the brand-new diagram on its own branch on the first dogfood run.
- The SAR/PROJECT_PATTERN lines say "text-diagram DSLs that cannot be verified against the code" so the spec's
  literal grep stays empty.
- Version bump committed before the diagram and the diagram pinned to that commit, because using-strata's
  SKILL.md is a pinned source.

### Gotchas (first occurrence each — no CLAUDE.md line yet; a repeat lifts them)
- bash 3.2 (macOS /bin/bash) mis-parses a quote inside "${var:-default}" — keep such defaults in their own assignment.
- BSD `seq 1 0` counts DOWN and emits two lines — fixture loops use bash arithmetic.
- In the interactive shell `grep` is rewritten to ugrep by the RTK hook; timings measured there do not match
  what a script sees (BSD grep) — measure inside the script.
- Archify `labelAt` is a point [x, y], not a fraction along the edge.
- Archify showcase fails composition/desktop-readability when viewBox width × node copy projects below 6 px at
  1440 px — shrink the viewBox before shrinking text.
- A tracked .strata/state file modified by add-debt blocks `git checkout` in a fixture — commit state before
  switching branches in tests.

### Review
- strata-diff-review could NOT run: the org hit its monthly spend limit (HTTP 429) when the subagent started.
  A manual compliance pass over T0–T5 was done in-session instead (24 checks, all green — see the close commit);
  bugs/security-lite were skimmed by the author only. Re-run the agent on main when the limit resets:
  it is advisory and cannot block, but it is the only independent read this branch has not had.
- Diagram check on this branch: silent. Pending ingest: none. Branch state folded here and deleted.

## 2026-09-12T22:04:45Z lint

- errors: 0, warnings: 0

## 2026-09-12T22:07:12Z auto-mirror

- pending_ingest: docs/superpowers/specs/2026-09-12-p4-field-patterns.md (mirrored docs/ -> raw/, ingest still owed)

[2026-09-12T22:25:00Z] ingest raw/superpowers/specs/2026-09-12-p4-field-patterns.md → updated: nothing in wiki/ (the spec's two stale mentions of `wiki/diagrams/strata.architecture.json` were reconciled to `system`, which sources/p4-field-patterns.md already said) — retires the marker for docs/superpowers/specs/2026-09-12-p4-field-patterns.md

## 2026-09-12T22:25:00Z review addendum — strata-diff-review ran after the spend limit was raised

VERDICT: FINDINGS · 0 Important · 5 Nit · "nothing here blocks integration". Verify lines honoured 10/12.
- Fixed on the branch (three nits): `diagram_check.sh` `record()` swallowed an `add-debt` failure and the
  closing line still said "recorded as wiki_debt" — it now counts recorded vs unrecorded, prints the honest
  "could not record … state does not validate" line, and `state_tools.py add-debt` validates the loaded state
  before answering "already present" (exit 0 now means "the item is in a VALID state file"); a test for an
  unreadable (mode 000) transcript was missing — added, root-guarded; the spec named the first diagram
  `strata.architecture.json` in two places while D2 and the plan said `system` — reconciled.
- Left as recorded (two nits): the plan file still says "one awk pass" and "merge-base window" where the code
  shipped a grep pipeline and a since-pinned-revision window — per this log's convention the dated plan is a
  record of what was decided that day and the correction lives here (2026-09-13 close entry); tests and
  implementation landed in one commit, so git holds no evidence of the red run — the red output was observed
  in-session (14 failures before the gate change, 2 before the add-debt change) but not committed. Process note.
- Nits not shown by the reviewer: CHANGELOG as unplanned release hygiene; audit item 6's extra LOW
  "render behind its source" check; block-reason wording differs from D1's literal text with the same content.
- Reviewer re-ran: validate §1–§13, cmp of the three shared scripts and WIKI.md, the archify validate 9/9,
  `system.html` has no script/link/fetch loads, `diagram_check.sh main` silent, wiki lint 0/0, and checked the
  friction counters against the four real transcripts on this machine (10/10 interrupts pass the user-line
  filter, 48/48 observed denials match the default regex).
- gotcha (first occurrence): a helper that answers "already present" before validating the file lets a caller
  report success on a corrupt state — validate first, then check membership.

Post-review suites: P4 diagrams 17/17, P4 friction 25/25, P2 28/28.

[2026-09-13T06:23:05Z] release 0.8.1 → skills/upgrade Step 6 offers the first diagram (archify present, wiki/diagrams/ absent); entities/upgrade-path.md updated; CHANGELOG [0.8.1]. Gap found while writing the "how to deliver 0.8.0 to adopted repos" answer: only init/adopt ever offered the seed.

## 2026-09-26T19:55:33Z auto-mirror

- pending_ingest: docs/superpowers/specs/2026-09-26-p5-provenance.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-09-26T19:55:56Z auto-mirror

- pending_ingest: docs/superpowers/plans/2026-09-26-p5-provenance-plan.md (mirrored docs/ -> raw/, ingest still owed)

[2026-09-26T20:09:58Z] ingest raw/superpowers/specs/2026-09-26-p5-provenance.md → created: sources/p5-provenance.md, entities/agent-session-trailer.md; updated: entities/diff-review.md (lenses, decided-not-asked), entities/stop-gate.md + entities/friction-capture.md (T6 interrupt anchor), glossary (5 terms), index, overview (v0.9.0).
[2026-09-26T20:09:58Z] ingest raw/superpowers/plans/2026-09-26-p5-provenance-plan.md → folded into sources/p5-provenance.md (T1–T6; T6 found by T3's own verify run over the P4 range).
[2026-09-26T20:09:58Z] diagram system → P5 provenance component + "why is this here?" edge, re-pinned to 526b4ea, viewBox 1280×860 → 1280×688 (Y rhythm ×0.8): fixes the viewport overflow visual-check had reported since P4 (1097 px at 1440×900). archify deliver 9/9, 0 errors / 0 warnings, evidence verified; visual-check pass. compare vs main: components +1 / moved 12, connections +1 / rerouted 5, boundaries changed 1 → history/2026-09-26-system.architecture.json.
- gotcha (first occurrence): git runs prepare-commit-msg for every rebase / cherry-pick pick, and does not skip it under --no-verify — a trailer hook needs a replay guard and a fail-open wrapper.
- gotcha (first occurrence): a failed archify deliver keeps the previous HTML, so a visual-check right after it inspects the stale artifact and passes.
- gotcha (first occurrence): bash 3.2 + set -u treats "${arr[@]}" on an empty array as unbound — inside a piped while-loop the loop dies silently.

## 2026-09-26T20:09:59Z lint

- errors: 0, warnings: 0

## 2026-09-26T20:22:46Z auto-mirror

- pending_ingest: docs/superpowers/plans/2026-09-26-p5-provenance-plan.md (mirrored docs/ -> raw/, ingest still owed)

[2026-09-26T20:22:46Z] review P5 (strata-diff-review, branch version with lenses) → VERDICT FINDINGS: 3 Important, 5 Nit shown, 2 more. Fixed on the branch: (I) archify compare had written architecture-delta.html (2.2 MB) + receipt to the repo root and they were committed — removed, ignored in .gitignore + templates/core/gitignore.tmpl; (I) routing verify had no recorded evidence — run and recorded below; (I) plan T4 named a claude-settings-hook.json note that was dropped — plan now says why (git hook, eng #9), plan text reconciled with git-hooks/ + fail-open wrapper + blame -w -M + one git log; (N) strata_why.sh reported nothing for a human commit that mentions "Agent-Session:" in prose — red test first, fixed (50/50); (N) upgrade's wiring probe used a literal .git/hooks — now git rev-parse --git-path hooks; (N) --history now says on stderr that -L is ignored; (N) «почему код такой» added to wiki-ingest triggers. Accepted: a tool_result that STARTS with the interrupt marker still counts (plan T6). Nits left: symlinked repo path may read as "another project".
[2026-09-26T20:22:46Z] ingest raw/superpowers/plans/2026-09-26-p5-provenance-plan.md → plan reconciliation only; sources/p5-provenance.md unchanged in substance.
- routing evidence (fresh headless sessions, --plugin-dir ., sonnet, hooks disabled, write tools disallowed): «почему в …strata_stop_gate.sh трюк с isSidechain? откуда этот код?» → strata:wiki-ingest; 'why is this code here: the replay guard in …strata_commit_trailer.sh?' → strata:wiki-ingest; «почему код такой в scripts/strata_why.sh…» → strata:wiki-ingest ×2.
- gotcha (first occurrence): a headless routing check run with hooks ON in a dirty tree is not read-only — the Stop gate's trigger (b) saw the pre-existing uncommitted diff and made the test sessions write wiki/log.md entries (reverted). Run routing checks with --settings '{"disableAllHooks":true}' and write tools disallowed.
- gotcha (first occurrence): archify compare writes architecture-delta.html + .receipt.json into the cwd — the repo root — unless an output path is given.
- gotcha (SECOND occurrence — P4 close had it as "git holds no evidence of the red run"): a verify step run in-session but recorded nowhere is, to the branch review, a verify that did not happen.
- open question: Stop-gate trigger (b) in a brand-new session counted the pre-existing uncommitted diff (≈36k lines) as that session's code change — is (b) scoped to the session stamp or to the tree?
[2026-09-26T20:23:44Z] diagram system → re-pinned to 7e26ee3 after the strata_why.sh review fix; compare: provenance only (0 semantic changes, no history snapshot); deliver 9/9, visual-check pass.

## 2026-09-26T20:46:46Z auto-mirror

- pending_ingest: docs/superpowers/specs/2026-09-26-p5-provenance.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-09-26T20:46:46Z auto-mirror

- pending_ingest: docs/superpowers/plans/2026-09-26-p5-provenance-plan.md (mirrored docs/ -> raw/, ingest still owed)

[2026-09-26T20:46:46Z] ingest raw/superpowers/specs/2026-09-26-p5-provenance.md → D9 declined (owner), D10 Stop-gate (b) per-session, D11 auto-sync to every project; updated: entities/stop-gate.md, entities/upgrade-path.md, entities/session-start-injection.md, glossary (auto-sync, scripts.history, strata-upgrade-all), index; CLAUDE.md Hard rules +2 (verify-not-recorded — second occurrence; regenerate scripts.history).
[2026-09-26T20:46:46Z] ingest raw/superpowers/plans/2026-09-26-p5-provenance-plan.md → T7 (close-out decisions) + T8 (update every project) folded into sources/p5-provenance.md via the spec.
- evidence: test_p1_gates 33/33 (red first on "pre-existing uncommitted code → clear"); test_p2_state 54/54 (apply-safe + auto-sync red first — 11 failures before the code; strata-upgrade-all tests were written AFTER the script, no red run); apply-safe dry-run over copies of the real app-a / app-b / app-c scripts/: SYNCED 6–7 each, CONFLICT lib/pending_ingest.sh + pre-commit/check_secrets.sh in app-a and app-b (local edits), AHEAD sync_raw_mirror.sh.
- gotcha (first occurrence): "installed has no line the template lacks" cannot tell an old shipped version from a local edit — any changed template line makes the diff two-sided. Keep a manifest of shipped blob hashes instead.
- gotcha (first occurrence): a script that overwrites itself in place (cp onto the running file) corrupts the running bash — replace via temp + mv.

## 2026-09-26T20:46:48Z lint

- errors: 0, warnings: 0
[2026-09-26T20:47:19Z] diagram system → re-pinned to 9a8e451; SessionStart node sublabel 'branch · debt · index' → 'context · auto-sync' (compare: 1 component changed) → history/2026-09-26 snapshot refreshed; deliver 9/9, visual-check pass.

## 2026-09-26T21:15:43Z auto-mirror

- pending_ingest: docs/superpowers/specs/2026-09-26-p5-provenance.md (mirrored docs/ -> raw/, ingest still owed)

[2026-09-26T21:15:43Z] review P5 delta b3f1194..9a8e451 (strata-diff-review, lenses) → 6 Important, 5 Nit. Fixed, red tests first (P1 38/38, P2 64/64): one-sided STALE no longer synced without the manifest; UNWIRED settings hooks block the version stamp; strata-upgrade-all and the nudge never downgrade (numeric compare, prerelease < release); tree_snapshot linear awk (3000 dirty files: 3.9 s → 0.3 s), bills |Δ| for pre-dirty files, raw UTF-8 paths, STRATA_SNAPSHOT_MAX fails open; SessionStart skips linked worktrees; symlinks LINKED; scripts/.strata-keep → KEPT. Clean-state Stop path held under budget (best of 7: 91–94 ms). The rollout Important is closed by the rollout itself (logged below).
[2026-09-26T21:15:43Z] ingest raw/superpowers/specs/2026-09-26-p5-provenance.md → D10/D11 review-round-2 paragraph; entities/upgrade-path.md updated.
- dry run (bin/strata-upgrade-all --dry-run --scan ~/Desktop/Projects): 5 repos clean (6–9 files), app-a + app-b: 6 synced, lib/pending_ingest.sh + pre-commit/check_secrets.sh edited locally — genuine improvements (app-b fixes a phantom-marker bug and a gitleaks short-circuit that weakened the guard) → candidates to upstream into the templates.

[2026-09-26T21:17:08Z] close: P5 branch strata/p5-provenance → merge to main + push (owner). Diagram re-pinned after round 2 (deliver 9/9, visual-check pass). Branch state folded here and retired:
- decisions: trailer id = CLAUDE_CODE_SESSION_ID, no active-sessions file (reviewed) · trailer skips rebase/cherry-pick, not sequencer/ (reviewed) · transcript offered only when its recorded cwd is inside this repo (reviewed, cso #3) · trailer wiring asked once, decline in git config strata.trailer (session) · lenses kept over eng #10 (owner) · auto-sync trusts only shipped versions — scripts.history (reviewed) · trailers stay in Strata's public history (owner) · change brief D9 declined (owner).
- gotchas recorded above this session: replay guard + fail-open wrapper for prepare-commit-msg; emptied-message rescue; bash 3.2 empty array under set -u; failed archify deliver keeps stale HTML; archify compare writes into cwd; headless routing checks need hooks off; one-sided diff ≠ old version (manifest); self-overwriting script needs temp+mv; BSD grep -f is quadratic. Second-occurrence rule applied once → CLAUDE.md "a verify you ran but did not record did not happen".
[2026-09-26T21:22:47Z] release 0.9.1 → found by the 0.9.0 rollout: UNWIRED matched hook commands by exact string, so app-c (mirror hook wired as $CLAUDE_PROJECT_DIR/scripts/wiki/sync_raw_mirror.sh) looked unwired and would have re-synced every session — now matched by script file name (red test first, P2 65/65). Test isolation: suites set CLAUDE_CONFIG_DIR to an empty dir — the real installed plugin had leaked into SessionStart fixtures. entities/upgrade-path unchanged in substance.
- gotcha (first occurrence): code that resolves 'the installed plugin' from ~/.claude makes every test fixture on the dev machine see the real install — isolate CLAUDE_CONFIG_DIR in tests.
[2026-09-26T21:23:38Z] diagram system → re-pinned to 6ff44b2 (0.9.1 version stamp only; no semantic change).

[2026-09-26T21:25:58Z] rollout 0.9.1 → plugin updated (marketplace + user scope + 3 local-scope installs: app-d, app-e, app-a; 6 registry entries point at deleted dirs — harmless). Every Strata project synced with --apply-safe from the installed 0.9.1, hooks exercised (SessionStart rc 0, Stop gate clear), ONLY Strata-owned files committed on each repo's current branch (not pushed), owner WIP untouched:
- app-e ea05ec8 + 793abf5 · app-f 57605fc + 1f71956 · app-c ed8cfda · app-d 8d53e47 (43 WIP files untouched) · app-a 9e8b931 · app-b cc326c6 · a portfolio hub (not a git repo) synced + stamped, nothing to commit.
- app-a + app-b: lib/pending_ingest.sh + pre-commit/check_secrets.sh KEPT via scripts/.strata-keep (local versions are improvements — app-b: phantom-marker fix, gitleaks no longer short-circuits the grep patterns; app-a: ingestable filter, guest-phone PII guard) → candidates to upstream. sync_raw_mirror.sh AHEAD in both.
- Agent-Session trailer hook copied everywhere, NOT wired (asked per repo — owner decision pending).
- final: strata-upgrade-all --dry-run → 7/7 at 0.9.1, 0 files to sync.
- found during rollout and fixed as 0.9.1: UNWIRED exact-string false positive (app-c); test fixtures leaking the real installed plugin. Process slip: one push of 3fc4ea1 went out with a validate run that had failed only its timing assertion (109 ms > 100 ms at load avg 8; 3/3 green on rerun) — a '&&' chain after grep; later pushes gated on validate's exit code.
[2026-09-26T21:27:21Z] ci fix → validate §2d failed on GitHub since 3fc4ea1: actions/checkout is depth 1, so gen_template_history.sh saw only HEAD's blobs and never equalled the committed manifest. --check is now 'every version visible here is listed' (subset) — verified: depth-1 clone passes, depth-1 clone with a drifted template fails (rc 1).
- gotcha (first occurrence): a check that regenerates from git history is only as deep as the clone — CI checkouts are shallow.
[2026-09-26T21:39:26Z] release 0.9.2 → upstreamed from app-b (owner: 'дополним страту'): docs/*.md-only pending markers (phantom 'all' marker), gitleaks adds to the secret patterns instead of replacing them, keyword rules split quoted/unquoted + value must end (no alarm on env.X / settings.x_password). Red first: P1 phantom case, test_secrets.sh 4/10 red → 10/10 (new suite, validate §15). app-a's ingestable-path list and guest-phone PII guard stay project-local (project-specific), kept via .strata-keep. entities/commit-gate unchanged in substance.
[2026-09-26T21:40:16Z] diagram system → re-pinned to 0.9.2 (version stamp only).
- gotcha (first occurrence): the secret guard's own test file is committed through the guard — assemble fake secrets at run time, never as literals.
[2026-09-26T21:45:35Z] rollout 0.9.2 → plugin updated (user + 3 local scopes); strata-upgrade-all synced pending_ingest.sh + check_secrets.sh everywhere; app-b now runs the shared template (its own tests/secret-guard.test.ts 13/13 on it, pending count unchanged) and its .strata-keep is gone; app-a keeps its project-specific versions, keep-list re-keyed to the 0.9.2 template. Commits pushed: app-a e6b4678 · app-b 5c536c8 + 4e67ba9 · app-c 4f1ea35 (+ rebased d6aae4f, 3f27229 earlier; WIP preserved) · app-d 6efe959 · app-e 48cd4db (pre-push gate run with the project's .venv-gate: ruff clean, 127 passed). app-f 0eae96b local only — no remote. Final dry run: 7/7 at 0.9.2, nothing to sync.
[2026-09-26T21:54:04Z] trailer wired in all six git projects (owner: 'подключи во всех'): app-a f8a2cdf, app-c 416a051, app-d 76f9b57 via the pre-commit framework (prepare-commit-msg stage; only that hook type installed — app-d's own pre-commit gates were never installed and stay so, reported); app-b 0482a2b, app-e c9a5eaf, app-f 679ff0c via .githooks/prepare-commit-msg (fail-open wrapper). Each wiring commit carries this session's Agent-Session trailer — the wiring verified itself. Pushed all but app-f (no remote). strata_why.sh in app-c names this session as 'another project — not opened' (it ran in the Strata repo) — the cwd rule working as designed.
- gotcha (first occurrence): pre-commit framework runs a hook with no `stages` at EVERY installed hook type — adding the prepare-commit-msg type doubles gitleaks/ruff unless default_stages is pinned to [pre-commit]. Fixed in reference/agent-session-trailer.md.
[2026-09-26T22:56:48Z] feature handoff (v0.10.0) → skills/handoff + router row + entities/session-handoff.md + overview/index. Verified by hand in two throwaway repos (claude -p --plugin-dir, resumed session): plain git repo — handoff-<session id>.md written, ${CLAUDE_SESSION_ID} substituted, hidden via info/exclude, "do not commit" honoured; Strata fixture — pending docs/api.md ingested (pending_ingest empty), branch state got decisions+gotcha, only verified work committed (feat: …, stub left unstaged), not pushed. Both files: 7 frontmatter keys, 8 fixed headings, one fenced block under ## Prompt. Routing (fresh session, RU phrase) → strata:handoff; «передай … другому агенту в соседнем worktree» → orca-cli. validate.sh PASSED.
[2026-09-27T08:16:52Z] feature context gate (v0.10.0) → bin/strata-context-gate + reference/context-gate.md + validate §16 (test_context_gate.sh 18/18). Live e2e in a throwaway repo (claude -p, project Stop hook → gate by absolute path, STRATA_HANDOFF_PCT=2 because a fresh 1M session already sits at ~3%): the session wrote its handoff by itself; a resumed turn was not gated again (marker); a default-threshold session ended normally in 1 turn. Real transcript of a 1M session at 31%: clear at 60, block at 5, 42 ms. Found: --plugin-dir does NOT put the working copy's bin/ on hooks' PATH (installed versions only) — call-by-name is verified after release. Threshold 60 (owner, 2026-09-27: hallucinations start past ~50-55%).
[2026-09-27T08:24:29Z] fix context-gate install (v0.10.1) → hooks do NOT get the plugin bin/ on PATH (only the Bash tool does): the 0.10.0 by-name entry ran in 8 ms and never found the gate. Earlier "bin on PATH for hooks" came from PATH inherited from the parent session, not from Claude. Install now runs the newest cached copy. Verified with env -i: 2% → handoff written by the session; resumed turn not gated; default 60% → 1 turn.
- gotcha (first occurrence): probing hook env from inside a Claude session inherits that session's PATH — probe with env -i, and delete the probe file before each run (a stale one read as success).
[2026-09-27T08:25:54Z] rollout 0.10.0 → 0.10.1 → plugin updated (user + 3 live local scopes: app-d, app-e, app-a); 6 local-scope records point at folders that no longer exist (old app-b path, 5 app-a worktrees) — left alone. Projects stamped 0.10.1 with 0 files synced, no git changes: app-a, a portfolio hub, app-b, app-c, app-d, app-e. app-f deliberately skipped (owner rule: never touched) — strata-upgrade-all has no exclude flag, so the per-repo check ran over an explicit list. Context gate installed in ~/.claude/settings.json (second Stop entry, Orca's own entry unchanged); resolves to 0.10.1.
[2026-09-27T19:21:52Z] decision ADR #6 → the HQ registry lists projects where they already live, from one source declared in hq.yaml: `paths` (default, no other tool) or `orca` (projects added to Orca + group names). Supersedes ADR #3 (nested layout, never built). One writer (the sync), identity from the source, removal only on a successful read without the entry, group ≠ hub (hub matched by path). entities/hq-mode, index, overview, glossary updated.

## 2026-09-27T19:21:53Z lint

- errors: 0, warnings: 0
[2026-09-27T19:23:50Z] feature HQ template (v0.11.1) → templates/hq/ (hq.yaml, CLAUDE.md.tmpl, WIKI.md, wiki/, page-templates/, projects|groups|people|decisions|ideas) + scripts/hq_registry.py (ADR #6: sources paths | orca; stdlib YAML subset it writes and reads). test_hq_registry.sh 35/35 (validate §17), made-up fixtures, the orca source driven by a fake CLI. 0.11.0 was withdrawn: it tied HQ to one Orca build (no paths source; a CLI without `repo groups` failed the whole read).
- gotcha (first occurrence): a script imported by a test leaves __pycache__ inside templates/ — tests set PYTHONDONTWRITEBYTECODE=1.

## 2026-09-27T19:24:38Z lint

- errors: 0, warnings: 0
[2026-09-27T19:25:16Z] diagram system → re-pinned to 5c6ae77 (0.11.1). No semantic change since 0.9.2: the handoff skill sits inside skills/*, the context gate is a user-scope hook outside the repo, HQ is above the repo. validate showcase 9/9, 0/0; deliver rc 0; diagram_check.sh clean.
[2026-09-27T19:50:43Z] hygiene → history rewritten before a public release: private project names, paths and people replaced with neutral ones (app-a…app-f), author Old-G; commit ids quoted above predate the rewrite. validate §7 now checks every tracked file (+ local .strata/private-markers). scripts.history keeps the pre-rewrite hashes so installed copies still auto-sync. diagram system re-pinned to a951095: validate showcase 9/9, deliver rc 0, diagram_check.sh clean.
[2026-09-27T20:52:34Z] feature hq-sync (v0.12.0) → skills hq-sync + hq-init, templates/hq/scripts/hq_sync.py (pages refreshed from the registry; owns machine frontmatter, the hq-sync:changes block and the wiki/index.md block; unchanged projects not written; needs_summary hands stale prose to the agent), page templates carry the sync markers. test_hq_sync.sh 27/27 (validate §18), made-up repos. P1 fast-path timing assertion flaked at load 10 (105/109 ms), passed at 90 ms on rerun — the gate is untouched by this change. wiki/sources/vnext-brief updated: its raw changed only by the history rewrite.
[2026-09-27T21:39:48Z] verify hq-sync (v0.12.0) live → a real HQ of 28 projects (source orca): first sync created 25 pages, the agent wrote their prose from hub pages and project docs; second sync rewrote nothing; found and fixed before release: an http(s) remote with credentials reached a page (now stripped, test added).
[2026-09-28T06:16:04Z] release 0.13.0 → HQ moved out into its own public plugin strata-hq (github.com/Old-G/strata-hq): /strata:hq-init, /strata:hq-sync, templates/hq and their tests removed here; group pages + hubs shipped there as 0.1.0. Why: Strata is thin per-project glue; HQ is a multi-project layer only some users want. ADR #6 kept as the record.
[2026-09-28T09:54:05Z] fix context-gate (v0.13.1) → also a PostToolUse hook: one turn fed by queued messages and background-agent results grew 53% → 67% to auto-compact with no Stop between, so no handoff was asked. Skips subagent calls (agent_id), one marker for both events, mid-turn wording; the reason names the owner's standing rule and the session's commit rules (a model had refused over 'do not commit'). test_context_gate.sh 23/23; live: PostToolUse at 1% → handoff file written after the first tool call, nothing committed.

## 2026-09-28T18:07:49Z auto-mirror

- pending_ingest: docs/superpowers/specs/2026-09-28-p6-behaviour-specs.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-09-28T18:08:20Z auto-mirror

- pending_ingest: docs/superpowers/plans/2026-09-28-p6-behaviour-specs-plan.md (mirrored docs/ -> raw/, ingest still owed)

[2026-09-28T18:22:38Z] ingest raw/superpowers/specs/2026-09-28-p6-behaviour-specs.md, raw/superpowers/plans/2026-09-28-p6-behaviour-specs-plan.md → created sources/p6-behaviour-specs.md, entities/behaviour-specs.md; updated entities/executable-wiki (first shipped slice), diff-review, branch-state, index, overview, glossary. The plan's Behaviour delta is summarised, not applied (D4) — light-finish 1b merges it. Eng review (strata-eng-review): APPROVE-WITH-CONCERNS, 13 findings folded in (merge point step 5 → 1b, no wiki_debt from owed, one plan lookup, pointer = test:/manual: code span, malformed delta = error). gotcha: docs/ edited through a python script bypass the PostToolUse raw mirror (it fires on Edit/Write only) — raw/ was stale until cp -p by hand; mirror after any scripted docs edit.
[2026-09-28T18:24:00Z] diagram system → re-pinned to 5902413; wiki node gains the requirements.py source pin (P6). archify validate showcase 9/9, 0 errors/0 warnings; deliver ok (artifact sha256 fad386ff…); compare: components 0 added/0 changed/1 evidenceChanged, connections 0/0/0, provenanceChanged → history/2026-09-28-system.architecture.json.
[2026-09-28T18:24:35Z] light-finish 1b (first live run) → the P6 plan's Behaviour delta applied to entities/stop-gate.md (2 requirements) and entities/commit-gate.md (2). Before: `requirements.py owed` listed 4 items, rc=1. After: owed silent rc=0; `check --strict` → 2 page(s), 4 requirement(s), 6 scenario(s), 0 manual, 0 error(s). Negative control: one needle changed to a string not in test_p1_gates.sh → check named it, rc=1; reverted.
[2026-09-28T18:32:46Z] ingest raw/superpowers/specs/2026-09-28-p6-behaviour-specs.md, raw/superpowers/plans/2026-09-28-p6-behaviour-specs-plan.md → diff-review round (strata-diff-review, VERDICT: FINDINGS, 4 Important): sources/p6-behaviour-specs.md gains the review paragraph; spec gains "Decided in implementation"; commit-gate "outstanding marker" scenario split in two (plan delta + page, owed still silent). correction: commit 5902413 said "validate.sh PASSED" — true when run, false for what it committed: §7 scans tracked files only and the spec was untracked at the time. gotcha: run validate.sh after `git add`, never before — an untracked file is invisible to §7 (private markers). Private project name removed from spec/raw/wiki; the branch is squash-merged so it never reaches the public history. gen_template_history.sh now unions with the existing manifest (two shipped hashes restored).
[2026-09-28T18:34:44Z] gotcha (second occurrence — see the 2026-08 `git restore` line): reverting a negative control with `git checkout -- <page>` threw away the page's uncommitted Requirements section (restored from a copy taken before the break). Negative controls are undone from a copy taken before the break, never with git restore/checkout. → CLAUDE.md line proposed, pending the owner's approval.
[2026-09-28T18:35:12Z] release 0.14.0 → strata/p6-behaviour-specs squash-merged into main as 4dc0da0 (the branch commits named above — 5902413, eaaa656, 3a454d0, aa902a6 — exist only locally; squashed so a private name in an early spec draft never reaches the public history). System diagram re-pinned to 4dc0da0: deliver showcase 9/9 pass; history snapshot updated; diagram_check main silent.
[2026-09-28T18:54:00Z] rollout 0.14.0 → marketplace refreshed; plugin updated at user scope 0.13.1 → 0.14.0 (the only live install; 6 local-scope records point at folders that no longer exist — left alone). One project first (manual --apply-safe: 2 synced, check rc=0), then strata-upgrade-all from the installed 0.14.0: 7 projects, 6 stamped 0.14.0 (a portfolio hub + 5 apps); one app keeps two locally edited scripts (pending_ingest.sh, check_secrets.sh) and stays stamped 0.10.1 — its new requirements.py/state_tools.py did land. All 7: requirements.py byte-identical to the plugin, `state_tools.py plan` present, `requirements.py check` rc=0 (no Requirements yet). Nothing committed in the member repos — the owner reviews there. Owner lifted the earlier never-touch exception for this rollout.
[2026-09-28T19:11:01Z] rule → CLAUDE.md Hard rules gains "undo a negative control from a copy, never git restore/checkout" (owner approved the line proposed in the P6 close; second occurrence of the negative-control cleanup gotcha).
[2026-09-30T13:21:05Z] feature llm-eval-evidence (v0.15.0) → source: claude.dev "Automating eval design and hillclimbing". Verified before building: Claude Code 2.1.283's bundled claude-api skill lists build-eval, hillclimb, prompt-audit, cost-optimize (subcommand table + shared/evals/*.md + runner-scaffold.mjs in the binary; results under .claude/hillclimb/<flow>/); the owner's AI apps mostly call other providers (one mixes in a Claude model), and the skill self-skips non-Claude code — so the METHOD is the rule, the tool one route. Shipped: feature floor #1 LLM-behaviour clause, strata-diff-review check, reference/llm-evals.md, tool-integration section, entities/llm-eval-evidence (new), ablate measuring method, CLAUDE.md no-paste routing rule. decision: not a new tier or risk surface — the ceremony stays adaptive, only the bar for proof changes. decision: no harness in Strata (routing evals, removed 2026-09-02).
[2026-09-30T18:07:53Z] diff-review llm-eval-evidence → VERDICT: FINDINGS, 2 Important fixed on the branch: (1) the branch failed its own rule — no-eval recorded in branch state decisions (Strata has no harness; text rule); (2) trivial-tier prompt tweaks never reached the check (diff-review stopped at "no plan") — the LLM-behaviour check now runs without a plan. Nits taken: the no-paste check covers the exact missed phrase; authors told where scores go; diff-review entity gains its v0.15 paragraph; tool-integration "all four" line; judge-is-not-the-model + blind baseline + saturated-climbs-cost added; owner's stack generalised in the public wiki. decision: in a repo whose product is instructions every skill edit is in scope — the default there is a no-eval: line until an eval exists.
[2026-09-30T18:09:05Z] light-finish llm-eval-evidence → branch state folded: decision (reviewed) "no-eval: Strata ships no eval harness; this branch adds a text rule"; gotchas: none; wiki_debt: system diagram pins (agents/strata-diff-review.md, skills/feature/SKILL.md, skills/using-strata/SKILL.md) — refreshed after the squash merge. State file retired.
[2026-09-30T18:09:36Z] release 0.15.0 → strata/llm-eval-evidence squash-merged into main as 2187096. System diagram re-pinned to it (pinned skills/feature, agents/strata-diff-review, skills/using-strata changed; picture unchanged): deliver showcase 9/9 pass; compare 0 added/0 changed/0 evidenceChanged, connections 0/0/0, provenanceChanged → history/2026-09-30-system.architecture.json; diagram_check main silent. Resolves the wiki_debt folded above.
[2026-09-30T18:14:16Z] rollout 0.15.0 → plugin updated at user scope 0.14.0 → 0.15.0; strata-upgrade-all: all 7 projects stamped 0.15.0, 0 files synced (no template script changed). The app that had stayed on 0.10.1 since two rollouts ago caught up: its scripts/.strata-keep was keyed to the two template versions lost in the history rewrite, so both locally extended scripts read as "edited locally". Diffed them against the 0.15.0 template first: both are template + project extensions that already carry the upstream fixes in their own form (gitleaks adds to the patterns; only docs/* markers count) — keep-list re-keyed to the current template blobs (backup kept), 2 KEPT, stamped 0.15.0. Found: requirements.py left scripts/lib/__pycache__/ in one repo that does not ignore it → fixed as 0.15.1.
[2026-09-30T18:15:24Z] release 0.15.1 → no-pycache fix; system diagram re-pinned to f42989b (requirements.py pin changed): deliver showcase 9/9; compare 0/0/0, provenanceChanged → history/2026-09-30 snapshot updated; diagram_check main silent.
[2026-09-30T18:16:36Z] rollout 0.15.1 → plugin 0.15.0 → 0.15.1 (user scope); strata-upgrade-all: all 7 projects stamped 0.15.1, 1 file synced each (requirements.py). The stray scripts/lib/__pycache__ this session had left in one repo removed; a check run there now leaves none. Nothing committed in member repos.
[2026-09-30T18:20:41Z] member repos → owner approved committing Strata files only: 6 git repos got one local commit each, "chore(strata): sync scripts to Strata 0.15.1" — only files byte-identical to the 0.15.1 templates (+ one re-keyed scripts/.strata-keep); nothing else staged, owners' own uncommitted work untouched; not pushed.
[2026-10-01T16:15:59Z] gotcha: the session shell is zsh — an unquoted $VAR holding several paths is ONE argument (git add saw a single path and failed), and macOS /bin/bash is 3.2 (no declare -A). For multi-repo loops write explicit paths or a bash function taking "$@"; never an assoc array. Also: archify-3.0 check (pending owner's go) found diagram_check.sh passes silently when archify validate fails for a non-pin reason (schema/composition) — 3.0 requires meta.output, so every current diagram would read as verified.
[2026-10-01T17:26:26Z] feature archify-3 (v0.16.0) → Archify 3.0.1 released 2026-09-28; this machine ran 2.17.0-dev.1. Checked 3.0.1 in scratch (sha256 = official manifest) before touching anything: meta.output now required (schema error without it), explicit viewBox held to a desktop-readability floor (5 of 6 diagrams on this machine failed; dropping viewBox → all 6 pass on 2.17 AND 3.0.1), meta.views ignored, new finalize + receipt files. Found: diagram_check.sh read any non-pin archify failure as "pins hold" — fixed (pins NOT verified), red first (18/19), then 19/19. Owner approved: archify 3.0.1 installed (2.17 kept in ~/.claude/backups/), contract in reference/tool-integration.md. no-eval: text rules in skills; Strata has no eval harness.
[2026-10-01T17:46:47Z] diff-review archify-3 → FINDINGS, 3 Important fixed: audit points at the contract; adopt/init/upgrade delete receipts and add their gitignore lines (older repos too); the "next branch close repairs it" decision recorded. Nits taken: stage-aware QUALITY line (pins held, only 3.0 desktop-readability failed), lock/pending receipts ignored, "exactly" scoped to local-only, non-object JSON guarded, placeholders keep the count at 20 without archify. gotcha: an apostrophe in a comment inside a bash single-quoted python -c block silently broke diagram_check.sh (bash -n passed) — the tests caught it; and a test under pipefail cannot pipe a command that exits non-zero into a detector — capture first.
[2026-10-01T17:47:46Z] light-finish archify-3 → branch state folded: 5 reviewed decisions (non-pin failures printed not recorded; NOPIN/QUALITY fail the verify so the next close repairs; deliver not finalize; drop viewBox; no-eval), gotchas in the line above. State file retired.
[2026-10-01T17:48:45Z] release 0.16.0 → squash-merged as cc14169; Strata's own diagram re-pinned to it and re-delivered on archify 3.0.1 (showcase 9/9 pass; meta.output added, viewBox dropped; receipt deleted). compare on 3.x validates both sides, so a pre-3.0 base fails it (meta.output missing, then desktop-readability) — compared against a temp base normalised to the contract: components 0/0/0/0, connections 0/0/0, presentationChanged false, provenanceChanged → history/2026-10-01 snapshot; contract + light-finish compare step updated. diagram_check main silent.
[2026-10-01T17:51:56Z] rollout 0.16.0 + archify 3.0.1 → plugin 0.16.0 (user scope); strata-upgrade-all: 6 projects + the hub stamped 0.16.0, diagram_check.sh synced. Five member diagrams made valid for archify 3.0.1 and re-delivered (meta.output, no viewBox; two gained connection ids; one local-only url set to the origin verbatim — that pin had failed origin-mismatch on 2.17 too): deliver showcase 9/9 each, compare vs previous JSON 0 semantic changes each. Before the fix the new diagram_check printed pins-NOT-verified / quality-check-failed in three of them; after, only "pinned file changed" remains in two (content debt, not re-reviewed). Owner-approved commits of Strata files only in 6 git repos, not pushed. Found: compare needs connection ids → 0.16.1.
[2026-10-01T17:52:52Z] diagram system → re-pinned to the 0.16.1 commit (only the using-strata version stamp changed; picture unchanged, no snapshot); deliver showcase 9/9 on archify 3.0.1; diagram_check main silent.
[2026-10-15T16:37:29Z] handoff → context gate at 61%: session saved to .claude/handoff/handoff-4c6e6edc-4434-4619-9cdd-3ab83de7b590.md. Next task not started: study github.com/morluto/rea for Strata (first fetch timed out on TLS). Open owner items: push the member-repo Strata commits; two member diagrams owe a content refresh (pinned files changed).
[2026-10-15T22:08:22Z] release 0.16.2 → Archify 3.1.0 (2026-10-13) checked: release zip SHA-256 matches the stable manifest (ffedc533…); test_p4 20/20 with ARCHIFY_BIN on 3.1.0; own diagram validate ok, deliver showcase ok (temp worktree), compare vs history/2026-10-01 0/0/0. Only contract change taken: GitLab web source links (3.1 adds provider gitlab). Verified on scratch worktrees of two member repos: gitlab.com SSH origin + https url → ok with and without provider; SSH host-alias origin + https gitlab.com url → origin-mismatch; alias url + provider gitlab → ok but links to the alias host → forge rule keeps aliases local-only; provider gitlab on 3.0.1 → schema/enum. Machine archify 3.0.1 → 3.1.0 (backup ~/.claude/backups/archify-3.0.1). Superpowers 7.0.0 checked, not installed: all 9 skills Strata names still exist; brainstorming's description widened to "planning anything new" — routing overlap with feature/lean-plan unchanged in kind, check by phrase in a fresh session after the owner upgrades. correction: the 2026-10-15 handoff line above named two private projects (already pushed in 4691d31) — names removed from the file, history keeps them. gotcha: running test_p1_gates.sh concurrently with validate.sh gave 2 false failures (shared gate state); alone 39/39 ×3 — run suites sequentially.
[2026-10-15T22:09:26Z] diagram system → re-pinned to the 0.16.2 commit 9203953 (only the using-strata version stamp changed; picture unchanged, no snapshot); validate ok, deliver showcase ok on archify 3.1.0 (now rendered with 3.1's default Live motion); compare vs history/2026-10-01 0/0/0, provenanceChanged only; receipt deleted; diagram_check main silent.
[2026-10-15T22:10:45Z] rollout 0.16.2 + archify 3.1.0 → plugin 0.16.1 → 0.16.2 (user scope, marketplace re-pulled); strata-upgrade-all from the 0.16.2 cache: 7 projects + the hub stamped 0.16.2, 0 files synced (no template script changed), nothing to commit in member repos. diagram_check main in the 5 projects with diagrams on archify 3.1.0: no pins-NOT-verified, no quality-check-failed; three print 'pinned file changed' (content debt, predates this release). Three GitLab-hosted member diagrams stay local-only: one has a gitlab.com origin and could switch to web links (content change in that repo, owner's call); two use an SSH host alias and must stay local-only.
[2026-10-17T20:14:04Z] fix stop-gate-committed-code (v0.16.3) → Stop gate trigger (b) counted only uncommitted lines, so an agent that committed 50+ lines and then stopped left a clean tree and was never asked for a wiki line. SessionStart stamps HEAD=; (b) adds commits in <start>..HEAD (no merges, committer time >= session start, wiki/ raw/ docs/ excluded); skipped when the start commit is not an ancestor of HEAD or the stamp has no HEAD= (fail open). HEAD read with builtins (git rev-parse on every Stop measured ~8 ms: clean path 102 ms vs 93 ms baseline on a loaded machine; builtins → 85-91 ms). Red first: the new commit-then-stop case read clear on the old gate. Verified: test_p1_gates 49/49 (was 39; +stamp HEAD, commit→block, commit+log→clear, 30+30 summed, pre-session commit date not billed, docs/ excluded, non-ancestor skipped, old stamp skipped, packed refs, linked worktree), validate.sh PASSED, every test_*.sh green, requirements check 0 errors (stop-gate gained 'Counts code committed this session'). Owed after merge: diagram system re-pin (stop gate, session start, using-strata stamp changed; picture unchanged).
[2026-10-17T20:58:08Z] diagram system → re-pinned to the 0.16.3 commit 2ae9f47 (stop gate + session start + using-strata stamp changed; picture unchanged, no snapshot); validate ok, deliver showcase ok; diagram_check main silent.
[2026-10-18T20:45:00Z] feat wiki-gates-close-holes (v0.16.4) → three ways code reached the remote with no wiki trace. (1) Stop gate trigger (e): (b) was satisfied by a log line committed or not, so a session could commit its code and leave the wiki uncommitted in its own tree (field: a dozen wiki pages uncommitted for a week). Now, once wiki/log.md grew this session, uncommitted wiki/ files newer than the session stamp block once when HEAD moved since the stamp or no code is left dirty; code still dirty = WIP, passes. (2) Push gate check_wiki_push.sh (A2b): refuses a push whose new commits change >= STRATA_PUSH_GATE_LINES (20) lines outside wiki/ raw/ docs/ and never touch wiki/log.md — the net for commits from other agents/editors/by hand; git pre-push stdin and pre-commit framework FROM/TO refs; new branch → <local> --not --remotes; tags/deletions/no wiki pass; STRATA_SKIP_WIKI=1. Wiring: reference/wiki-push-gate.md; upgrade check prints UNWIRED git pre-push without failing (git hooks are per clone — failing would block every auto-sync); /strata:upgrade Step 3.6 wires it; Strata dogfoods it in .githooks/pre-push. (3) (b) threshold 50 → 20. Red first: the 25-line and both trigger-(e) blocking cases read clear on the 0.16.3 gate (65/68). Verified: test_p1_gates 70/70 (49 → 70), validate.sh PASSED, every test_*.sh green, requirements check 0 errors (stop-gate +2 requirements, commit-gate +1), `git push --dry-run` runs the gate. Perf: the 100 ms fast-path check flaked at 135-150 ms under load average 15; paired old/new runs on one fixture measured 84-94 vs 85-100 ms best-of-10 — parity, the extra check never runs on the clean path.
[2026-10-18T20:55:00Z] diagram system → commit gate node is now 'Commit + push gates' (pre-commit · pre-push) with check_wiki_push.sh pinned as A2b; re-pinned to the 0.16.4 commit c5d6fbf (stop gate, upgrade check, using-strata stamp changed); validate ok, deliver showcase ok.
[2026-10-18T21:20:00Z] fix push-gate-own-scripts (v0.16.5) → first rollout of 0.16.4: the push gate refused a 76-line commit that only re-synced Strata's hooks (scripts/hooks/strata_*, lib/, pre-commit/check_*). Strata's own installed scripts are now excluded by name in the push gate's pathspec, like wiki/ raw/ docs/. The Stop gate keeps counting them (a session that commits a sync writes one log line; unchanged). Red first: the new case read refused on the 0.16.4 gate. Verified: test_p1_gates 71/71, validate.sh PASSED.
[2026-10-18T21:22:00Z] diagram system → re-pinned to the 0.16.5 commit d8e240a (push gate + using-strata stamp changed; picture unchanged); deliver showcase ok.
[2026-10-18T22:30:00Z] add product-ready-architecture (v0.16.6) → reference/product-ready-architecture.md (level 1 always, level 2 under .strata/profile=product); strata-eng-review item 7 checks plans against it; wiki/entities/product-ready-architecture.md.
[2026-10-21T22:44:34Z] feat deepen (v0.17.0) → new skill /strata:deepen: altitude (outcome behind the ask), depth (what the best practitioner adds, start material, methods/tools, proof outside the model), ambition (target tweaking cannot reach, inside scope), range (2-4 fields as sequential subagents, risky + people-facing only), outside judge (a model that did not build it; risky, on the diff before light-finish). feature runs it on standard/risky between Think and Plan; lean-plan copies the Deeper ask as intent + success criterion; SessionStart prints the rule. Routing measured in fresh claude -p sessions (plugin-dir): a plain build request in a Strata repo made 0 Skill calls in 3 runs (feature not reached either — pre-existing); deepen listed with its description dropped by the skill-listing budget in one session. So: opt-in UserPromptSubmit hook bin/strata-deepen-gate (reference/deepen-gate.md), installed like the context gate; polite note 0/1, imperative 'FIRST action is the Skill tool' note 2/2 first-call strata:deepen. Verified: test_deepen_gate 10/10 (validate §16b), validate.sh PASSED. no-eval: routing checked by phrase in fresh sessions (n=2), no held-out eval set for skill routing yet.
[2026-10-21T22:47:26Z] fix gates-python-isolated (v0.17.0) → automated security review: python3 -c puts the hook's cwd (the project) on sys.path, so a json.py in a cloned repo ran on every prompt (deepen gate) / stop (context gate). Both gates now python3 -I. Red first: the new shadowing case fails on the -c gate (10/11), passes on -I (11/11); context gate 23/23.
[2026-10-22T22:02:38Z] fix deepen-codex-review (v0.17.0) → outside review (Codex) found two gaps, both reproduced red first (test_deepen_gate 11/13): (1) feature re-ran /strata:deepen after the prompt gate already ran it — feature's Delegation now says once per ask, reuse that Deeper ask (range included); (2) the all-projects gate asked for strata:deepen where the plugin is not enabled — the note now names the skill file to follow by hand, same as the context gate (chose fallback over a no-op: a global install is the owner's choice for every project). Verified: test_deepen_gate 13/13, validate.sh PASSED. no-eval: skill-text change checked by assertion only, no routing eval set yet. wiki/entities/deepen.md, reference/deepen-gate.md updated.
[2026-10-23T21:38:38Z] fix diagram-short-revision (v0.17.1) → outside review (Codex): the 0.17.1 re-pin (1176357) was a hand edit, so system.html's evidence panel said @3fa6bbd while its links and the JSON pin said 886955b. Red first: new validate.sh §13b (each wiki/diagrams render's evidence revision == its JSON pin, shortRevision a prefix of it) failed on system.html. Fix: re-rendered with archify finalize (validate · deliver · check · browser-check pass); the HTML diff is that one field. Verified: §13b green, diagram_check.sh main clean, claude plugin validate passed, all test_*.sh green except timing assertions (P1 clean-state <100ms, P4 friction +150ms) that fail the same way on clean main at load average ~65 — environment, not this diff. Wiki/dev-check only: no plugin release.

## 2026-10-31T20:37:27Z auto-mirror

- pending_ingest: docs/superpowers/plans/2026-10-31-review-md-plan.md (mirrored docs/ -> raw/, ingest still owed)

## 2026-10-31T20:50:36Z lint

- errors: 0, warnings: 0
[2026-10-31T20:51:34Z] ingest raw/superpowers/plans/2026-10-31-review-md-plan.md → new entities/review-md.md (owner's REVIEW.md, Important / Nit / Pre-existing via line_origin.sh, bug class, no repeats, review-round cap 3, PR Testing / Risk / How to revert); entities/diff-review.md gains its v0.18.0 section; index row added.
[2026-10-31T20:58:53Z] fix review-md-codex-r1 (v0.18.0, pre-release) → outside review (codex review --base main) found three gaps, each reproduced red first (test_p7 73/84): (1) a still-open Important from PREVIOUS could leave VERDICT CLEAN + "Nothing to fix" — the first line now carries `· <o> still open` and CLEAN needs none new and none still open; (2) review-round advanced the checkpoint before the review ran, so an interrupted review skipped its scope — now two calls: `review-round <branch>` writes nothing, `--done` records after the report; (3) the state file review-round made for a planless branch read as a plan (goal "close branch X") — it now has an empty goal, and diff-review treats an empty goal as no plan. Also: a non-Important "Decided, not asked" row is not counted as a finding (seen in the fixture run). test_p7 84/84, P2 66/66, P6 51/51.
[2026-10-31T21:04:25Z] fix review-md-codex-r2 (v0.18.0, pre-release) → outside review round 2 (codex review --commit ba2c898, the new diff only) found two more, red first (test_p7 74/87): (1) --done sampled HEAD after the review, so a commit landing during the review was skipped by the next round — the ask line now says `AT <sha>` and `--done <AT>` records that commit (a non-commit or a missing AT → exit 1); (2) a planless branch's early return skipped round 2+'s new-diff scope and PREVIOUS reconciliation — the no-plan stop now does both first. Fixture runs (fresh claude -p, plugin-dir): round 1 → count line, class row clean.sh:6,7 + deploy.sh:5 (pre-existing via line_origin.sh), nit cap 1 held (1 shown / 5 counted), human sign-off deploy.sh; round 2 (SINCE af67e4d) → new diff only, PREVIOUS 2 Fixed / 2 Still open, a new instance of the same class found (rm -rf $HOME/…), '1 still open', VERDICT FINDINGS. adopt Phases 1–2 on a scratch copy of a small TS repo → REVIEW.md 9 lines, no placeholders, rules from the repo (MCP tool schemas, JXA scripts, purge-db). Routing: «заканчиваем, мержи» and 'wrap this up' → strata:light-finish as the first call (2/2). P1 timing assertions fail under load average 30–74 on main too (105 ms vs 130 ms on the branch, same minute) — environment.
[2026-10-31T21:09:06Z] diagram system → re-pinned to the 0.18.0 commit d0c2502; council node now 'plan · diff · REVIEW.md' with sources diff review + templates/core/REVIEW.md.tmpl + lib/line_origin.sh (archify allows 3; the eng-lens pin dropped). archify 3.1.0 finalize: validate · deliver · check · browser-check pass; compare vs 886955b: components changed 1, connections 0, presentation unchanged, semanticSha256 d969a45f → 5473f799 → history/2026-10-31-system.architecture.json. diagram_check.sh main silent. Review loop of this release: 3 rounds of codex review (base main → ba2c898 → d0c2502): 3 + 2 findings fixed, round 3 clean.
[2026-10-31T21:17:19Z] rollout 0.18.0 → pushed e0034f1; marketplace re-pulled; plugin 0.17.1 → 0.18.0 at user and project scope; cache byte-identical to the repo on the review files; using-strata stamp v0.18.0. One project first (manual --apply-safe from the installed 0.18.0: SYNCED lib/line_origin.sh + lib/state_tools.py, re-check clean, line_origin.sh and review-round ran, SessionStart rc 0), then the rest: 7 of 10 stamped 0.18.0 with 0 left to sync (a portfolio hub + 6 apps; two keep their locally extended scripts as KEPT/AHEAD), the two files committed alone on each repo's current branch, nothing pushed, owner WIP untouched. 3 skipped — tracked files modified by other work in progress; they stay 0.17.1 until their next session's auto-sync. No repo has a REVIEW.md yet (strata-upgrade-all names all 10; drafts only on the owner's yes).
[2026-10-31T21:39:36Z] fix push-gate-line-origin (v0.18.1) → found by the 0.18.0 rollout: a project's push of the script sync was refused by the A2b push gate — lib/line_origin.sh missing from the Strata-owned exclusion list. Class test added to test_p1_gates (a commit touching every shipped template script must push without a wiki line), red first (70/72: the new case refused), green after the exclusion (71/72; the remaining red is the clean-state timing assertion at load, same as main).
[2026-10-31T21:50:58Z] rollout 0.18.1 + REVIEW.md → plugin 0.18.0 → 0.18.1 (user + project scope); all 10 projects stamped 0.18.1. REVIEW.md drafted per repo from its own default branch (2 pilots by hand, 7 by parallel read-only agents; 9 lines each, every named path checked to exist) and committed straight to main through a worktree on origin/main (no branch switch, owner WIP untouched): 7 pushed — CI checks green, manual deploy jobs left alone, two repos whose CI deploys on every main push got [skip ci] (pipelines skipped, no deploy); 2 local-only (one deploys to Vercel on push, one has no remote). The same way the script sync reached origin/main in the 7. The first pilot push surfaced the 0.18.0 push-gate gap (line_origin.sh) → fixed as 0.18.1, and the fixed gate then let a project's sync through.
[2026-11-14T15:18:54Z] fix deepen-gate-machine-messages (v0.18.2) → the gate asked for a deepen pass on background-task notices and relayed messages (30 days on one machine: ~5.4k notes, about half on machine text). A prompt opening with a harness tag passes; ~/.config/strata/deepen-skip (one regex per line, start-anchored) or STRATA_DEEPEN_SKIP adds prefixes; bad regex ignored. test_deepen_gate 13 → 23 cases (5 red on the old gate: tag, skip file, BOM, XDG default, env); review: non-UTF-8 skip file no longer turns the gate off, tag must be hyphenated so pasted HTML still counts as a person.
[2026-11-16T17:31:58Z] fix deepen-gate-codex-findings (v0.18.3) → two Codex P2 findings on 0.18.2: a hyphenated custom element (<report-table>) at the start of a request was taken for a harness tag — now only a list of harness tags passes; an OverflowError pattern (Relay{4294967296}) disabled the whole gate — now dropped alone. test_deepen_gate 23 → 28 cases, 2 red on the old gate (custom element, overflow).
[2026-11-27T18:23:16Z] feat light-finish-ff-main-checkout (v0.19.0) → after a merge the main checkout stayed behind its base (work happens in worktrees), so the next worktree or deploy started from old code. light-finish step 6 now fast-forwards the main checkout when it sits on base (fetch + merge --ff-only), keeps uncommitted changes, never stashes or resets, reports a refusal to the human; verify: status -sb shows no behind. validate.sh PASSED.
[2026-12-21T09:00:00Z] fix gates-and-handoff (v0.19.1) → deepen gate lets questions, audits and exact specs pass (its header promised it); context gate reason and handoff step 0 wait for live subagents; handoff does not commit or write into a non-worktree main checkout; feature treats office-hours/autoplan/light-finish/audit as optional; verify: test_deepen_gate 38/38, test_context_gate 24/24.
[2026-12-22T07:48:10Z] feat fix-the-class (v0.20.0) → the reviewers named the bug class at branch close, the steps that plan and make a fix did not. One source reference/fix-the-class.md, cited by feature (floor #5), lean-plan, refactor, strata-diff-review ("Class fixed?", also without a plan); one SessionStart line reaches adopted repos, one CLAUDE.md.tmpl rule new ones. Eval (sonnet, headless, user CLAUDE.md off; throwaway repos, one bug in 3 places + a look-alike that must not change; places fixed): dev amounts 0.19.1 1/3 1/3 → 0.20.0 3/3 3/3 3/3; dev paging 1/3 1/3 → first wording 1/3 1/3 (siblings named, not fixed: "ask before going past the task" read as extra scope) → final 3/3 3/3; held-out e-mail case, written after the final wording 1/3 1/3 1/3 → 3/3 3/3 3/3; look-alikes intact in all runs; typo control: one file, one line in both. Outside review round 1 (codex): 0 P1, 4 P2 fixed — a place found after plan approval goes into the plan first; hook and template ask to test every place; linked-worktree delivery stated; reviewer eval recorded. Round 2: 0 P1, 4 P2 + 1 P3 fixed (approval kept past an approved plan; a mention is not a reason; chat-only deferrals go to the commit message; exemption = cosmetic only; delivery limits stated). After round 1 wording: amounts 3/3, paging 3/3, held-out 3/3 3/3, typo one line. Reviewer eval (no plan, sonnet): partial fix 0.19.1 0/2 caught → 0.20.0 2/2 with every sibling; complete fix 0/2 false alarms. verify: test_p7_review 99/99, test_p1_gates 72/72 (its 100ms timing case flaps on a loaded machine: main 95ms, branch 96ms). Final text re-run: amounts 3/3, paging 3/3, held-out 3/3 3/3, typo one line; reviewer partial 2/2 caught, complete 0/2 false alarms. Round 3: 0 P1; 2 P2 fixed (uncommitted fix is read; a reason written between rounds closes the finding), 1 declined — a separate approval for every sibling would undo the rule; an approved plan is already protected.
[2026-12-23T17:49:22Z] fix codex-review-2026-12-23 (v0.20.1) → five P2 from the outside review of e9d4127 + 065c1d3. Deepen gate: exemptions matched words or the opening clause; now a requested change in any clause wins (class: all three exemption rules, one `is_exempt`). Handoff: absolute git paths (extent: 1 of 4 comparisons in the repo was relative) and a fallback folder keyed by full path (1 place). diff-review: a class row closes only when every location is accounted for (1 place). feature: finishing by hand applies the behaviour delta via light-finish step 1b (1 of 4 hand fallbacks dropped a step that changes the wiki). verify: the new cases were red before the fix (handoff 8, deepen 16, p7 8), green after. no-eval: the reviewer, feature and handoff edits correct a wrong instruction — text and command tests only, no model run.
