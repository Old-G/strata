---
name: feature
description: Use when the user wants something BUILT or CHANGED end-to-end — 'build X', 'add X', 'ship this properly', 'run the flow', «добавь», «сделай фичу», «надо чтобы», «запили», «поменяй поведение», «реализуй». Classifies the task (trivial/standard/risky) and runs only the ceremony that fits, behind a floor of evidence, risk escalation, drift-close and git safety.
---

# Feature — adaptive-ceremony feature flow

Strata's PROCESS spine: trivial work goes fast, risky work gets real guardrails, and the framework decides — not the human. Built for frontier models, so it deliberately carries **less** scaffolding than classic pipelines: state intent, then let the model work.

## Phase 0 — Triage (always, cheap)

Classify the request with `${CLAUDE_PLUGIN_ROOT}/skills/feature/sections/triage.md`. Emit **tier + one-line why + what you'll skip + the effort level**, then proceed — no confirmation gate. The user may say "go higher / lower" at any time; re-scale immediately. Bias **up** on doubt.

## The floor — always, every tier

1. **Evidence** — show that the change works: run the real test or command and report its output. Ask for proof, not reassurance. When the evidence is a failing test you are about to make pass: `touch .strata/guard-tests` before the first code edit, `rm -f .strata/guard-tests` once green — the PreToolUse guard keeps test files read-only in between, so the proof cannot be weakened by the fix. Fix the code, not the test.
   **When the change alters what a model does** — a prompt, a skill, a tool description, the model or effort, the harness feeding them — one good run is an anecdote: the evidence is the same eval before and after, on a held-out split the change was not tuned on, and a train-up/test-flat result is reverted. Record the before/after scores in the commit message or `wiki/log.md`. No eval yet → build one or record `no-eval: <reason>` (branch state `decisions` or the commit message) and call the evidence what it is. Method and tooling (`/claude-api build-eval` · `hillclimb`, or the project's own harness): `${CLAUDE_PLUGIN_ROOT}/reference/llm-evals.md`.
2. **Risk escalation** — a risk surface (see the rubric) makes the task `risky`, however small it looks.
3. **Drift-close** — if docs or a documented fact changed, run `/strata:wiki-ingest` on them; otherwise nothing to do.
4. **Git safety** — work on a branch, keep commits reversible, never write silently to the default branch.
5. **Fix the class** — when the change repairs something wrong (behaviour, data, a documented fact), the reported place is one example: name the root cause, search for every place that shares it and state the count, fix them all in this change — they are the task, not extra scope — where the rule lives once if it can, and check them plus the neighbours that must not change. Ask first only when that touches someone else's decision, money, production data or a public contract, or goes past a plan the user already approved. A cosmetic edit (a typo in prose, a rename that repairs nothing) or new behaviour skips this. Method: `${CLAUDE_PLUGIN_ROOT}/reference/fix-the-class.md`.

## Effort per tier

`trivial` → low · `standard` → medium · `risky` → high (xhigh for demanding agentic or multi-file work). Effort is the main cost lever; prefer thinking on at low effort over turning thinking off.

## Tier → phases

| Phase | trivial | standard | risky |
|---|---|---|---|
| Think | restate the ask in one line | light grill via `/strata:office-hours` (intent + success criterion) | `/strata:office-hours` — grill to convergence, design doc |
| Deepen | none | `/strata:deepen` — outcome, practitioner's methods, target, proof | `/strata:deepen` + range lenses on work that faces people |
| Plan | none | `/strata:lean-plan`, short | `/strata:lean-plan`, complete-but-lean |
| Council | none | none by default | 1–2 risk-matched lenses (below) |
| Build | implement, then evidence | implement, evidence on the core | implement, evidence per meaningful step |
| Finish | `/strata:light-finish` | `/strata:light-finish` | outside judge on the diff (deepen step 5), then `/strata:light-finish` + an explicit gate |
| Drift-close | floor #3 | `/strata:wiki-ingest` + scoped mini-`/strata:audit` | `/strata:wiki-ingest` + mini-audit |

`office-hours`, `autoplan`, `light-finish` and `audit` may be turned off by the user. Each is used **only if the skill is available in this session; otherwise** do its job by hand: Think → ask the user for the intent and the success criterion, one question at a time, and write them down; Council → spawn the chosen `strata-*-review` agents yourself; Finish → confirm the build is green; if the plan has a `## Behaviour delta`, apply it to `wiki/entities/` and commit it on the branch as step 1b of `${CLAUDE_PLUGIN_ROOT}/skills/light-finish/SKILL.md` says (the file is there even when the skill is off), verified by `python3 scripts/lib/requirements.py owed` printing nothing and `requirements.py check` showing no `ERROR` on those pages — nothing later applies it, `wiki-ingest` leaves requirements alone; review the diff against the plan; then ask the human to merge, open a PR or keep the branch; Drift-close audit → check only the wiki pages and docs the change touched. Never stop the flow because one of them is missing.

## The council — risk-triggered, lens-selected

Only on `risky`, and only the lenses the risk actually calls for: security or PII → `strata-cso-review` · frontend or UX → `strata-design-review` · architecture or complexity → `strata-eng-review` · scope or "is this the right problem" → `strata-ceo-review`. Use the full panel only when several of those risks genuinely coincide; `/strata:autoplan` can drive it when that skill is available. Its job is an **independent adversarial read of a risky surface** — not a routine second pass over ordinary work. Surface reviewer disagreements to the user rather than averaging them away.

## Context discipline

Answer quality decays as a session fills up, so long work is split rather than pushed through one conversation:

- **Split long work into short passes.** One meaningful unit per pass, one commit per unit.
- **Run each unit in a fresh agent.** Give it exactly the context it needs; don't let it inherit the whole conversation. A tired context reviews its own work with a tired eye.
- **Hand off, don't hope.** When work crosses a session, an agent, or a pass, write a compact handoff: the goal, what's done (with commit refs), what's next, the constraints and decisions already made, and how to verify. Keep it short enough to paste. It replaces re-reading the transcript.

## Delegation

Think → `/strata:office-hours` (if available) · Deepen → `/strata:deepen` (runs by itself on standard and risky; its Deeper ask is the plan's intent and success criterion — once per ask: when the prompt gate or the user already ran it this session, reuse that Deeper ask, range included, instead of running it again) · Plan → `/strata:lean-plan` · Council → `/strata:autoplan` (if available) or the `strata-*-review` agents in parallel · Finish → `/strata:light-finish` (if available) · Knowledge → `/strata:wiki-ingest`, `/strata:audit` (if available).

**Superpowers is optional.** If `superpowers:*` skills are installed you may use them as accelerators on `risky` work. Absent — the native path above is complete; nothing degrades.

## Never

Skip the floor. Skip Deepen on standard or risky work. Treat a risk-surface task as trivial. Run the council on trivial or standard work by default. Claim something works without showing its evidence.

## Do NOT use when

- The user is asking a question about the project rather than requesting a change — that is a wiki query.
- The change is already implemented and just needs integrating — that is `light-finish`.
- The idea has not been pressure-tested and the user is unsure it should exist — that is `office-hours`.
