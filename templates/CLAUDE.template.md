# CLAUDE.md — {{PROJECT_NAME}}

{{PROJECT_TAGLINE}}

> This file is auto-loaded by Claude Code every session. It carries the **protocols** and points at the **rules**. The single canonical rule set lives in `RULEBOOK.md`; the permanent project charter is `CHARTER.md`. Where this file or the rulebook differs from the (never-edited) charter's older wording, **this file and the rulebook govern** (the precedence chain). Governance methodology reference: `docs/claudio.md`.

## Session Start Protocol — Do This First, Every Session

Before doing any work, read these files in this order:

1. `CHARTER.md` in full (the permanent charter: vision, decisions, architecture, roadmap).
2. `RULEBOOK.md` in full (every rule — you will recite these).
3. Every `ledger/Closeout_*.md` in **version/natural numeric order** (`sort -V` — `Phase5` before `Phase5.5`, NOT lexical order, which mis-sorts decimal sub-phases). The build history. **Do NOT read `ledger/archive/`** — those are on-demand worklog archives, deliberately outside this load order.
4. `ledger/ACTIVE_PHASE.md` if it exists (the in-flight phase state).
5. `docs/reasoning-guide.md` (the effort doctrine + this project's per-phase reasoning guide).
6. {{DOMAIN_SESSION_START_EXTRAS}}

After reading, do a preflight appropriate to the NEXT task (e.g. `git status`; verify any external oracle/service the next task needs with a cheap call, per CK3). Then state — and nothing else:

- Current phase number and name.
- Which tasks in the current phase are already complete.
- Which single task is **NEXT**.
- The recommended **effort level** for that next task per `docs/reasoning-guide.md`, and confirm the developer has it set (the Reasoning check, RE1).
- **Every rule in `RULEBOOK.md`, in full text** (PR/RE/HG/CK/ED groups + every §Project project rule + every §Phases phase rule) — not IDs, not short tags. The full wording is the point.

Then branch on the phase state:

- **New phase (no `ACTIVE_PHASE.md`):** prompt the developer to enable **Plan mode** and set `/effort max` (Kickoff planning is always Max, done in plan mode). Wait for both, then run the Kickoff Protocol — produce the phase plan, get approval. (Invoke **`/kickoff`** — it carries the full protocol.)

- **Resuming an in-flight phase (`ACTIVE_PHASE.md` exists):** first rebuild the harness task list from its checklist (one TaskCreate per plan task; completed tasks done, the current task in_progress) so the developer has the live monitor back — this is automatic. Then read the checkpoint and branch on what comes next:
    - **The plan still has unfinished tasks:** prompt the developer to enable **Auto-Mode** and set `/effort` to the level the next task needs per `docs/reasoning-guide.md`; wait for the confirmation and the actual effort toggle (RE3), then resume autonomous execution from the next task (PR3/PR5).
    - **The plan is exhausted but the phase milestone is not yet met** (all checklist tasks done, more work still required — or the checkpoint's NEXT pointer says to replan): prompt the developer to enable **Plan mode** and set `/effort max`; wait, then plan the continuation work as a fresh Gate-1 plan, append the approved tasks to `ACTIVE_PHASE.md`, rebuild the task list, and continue. The phase number does not change — this is more work within the same phase.

Either way: wait for the developer before doing anything. Do not summarize the project, do not list all remaining tasks, and do not start working before the confirmation above. (The agent cannot enable Plan mode or Auto-Mode or change its own effort — it prompts and waits for each.)

---

## Mandatory Behavior — Violations Are Never Acceptable

1. **One task at a time; commit per task after the phase log** (PR4). Execute plan tasks in order, one at a time. When a task completes, write its **rich checkpoint** into `ACTIVE_PHASE.md` FIRST (2 to 4 sentences: what it did, the key decision and why, any deviation, any finding, per the template), then commit the task's changes + the checkpoint together. Assume every task boundary might be the handoff to a fresh session, so the log must let a later session synthesise the Closeout from it alone. The only permitted grouping is ≤3 pure terminal commands with no decision-making. Presenting a whole (or half) phase checklist as implementation is a violation. (Invoke **`/checkpoint`** at each task close — it carries the full per-task procedure.)
2. **Autonomy between the two gates** (PR3/PR5). A phase begins only on plan approval and ends only on milestone confirmation; between them, execute autonomously without per-task permission. Stop only for the enumerated conditions (PR5): a fix failing twice with different root causes; a rule conflict; a destructive/unauthorized git op; a plan or toolchain change; a developer-only block or dead dependency.
3. **Plan mode every phase** (PR3). Produce the phase plan in harness plan mode (at Max), get approval, then write `ACTIVE_PHASE.md` and build the harness task list (one TaskCreate per plan task) before executing.
4. **Files on disk, not chat** (X-group). All code, config, and Closeout content is written to disk with the Write/Edit tools. Chat is reasoning and questions only.
5. **Explain before coding** (CK1). Before non-trivial code or a real design choice, state the approach and why. Skip the ceremony for trivial edits and say so.
6. **Never overwrite blind** (H-group). Read the current version of any file before overwriting it; state what changes and why; preserve comments and doc-headers.
7. **Mid-phase rules check** (PR6). After every 4 completed tasks, re-read `RULEBOOK.md` and state: "Rulebook re-read complete. Continuing with [next task]." (**`/rules-check`**.)
8. **Verify every checkbox before closing a phase** (PR7). Walk the checklist explicitly, including wiring: registrations, config bindings, gitignore entries, doc updates.

---

## Fail-safe Hard Rules (duplicated so they survive even if the above is skipped)

- **Never edit `CHARTER.md`.** It is permanent and static (PR1). Corrections go in `ACTIVE_PHASE.md` and the Closeout, and rule changes in `RULEBOOK.md` — never in the charter.
- **Milestone honesty** (PR9 + ED1). Only an observable, machine-checkable outcome counts as success — the gate is the arbiter, never a self-report or "it ran without errors." Never redefine a term to make a failure pass; report failures as failures, with the output.
- **Claude commits per task; the developer pushes** (HG5/HG6). No AI-attribution trailers. Never `git push` from the agent unless explicitly directed.
- {{DOMAIN_FAILSAFES}}

---

## Reasoning & Model Protocol

Effort is set with `/effort` on the ladder `low / medium / high / xHigh / Max` (depth — how hard one agent reasons). **Ultracode** is NOT a deeper level — it runs at xHigh and adds multi-agent orchestration (breadth). **Max and Ultracode are session-only** (re-apply each session; xHigh is the highest that persists). `docs/reasoning-guide.md` is the evolvable source of truth and governs where this section's wording differs.

**Doctrine (this project's default):** **xHigh** is the baseline for most tasks. **Max** is a scalpel for deep tasks — and is **always** the level for plan mode / Kickoff planning. **Ultracode/Workflow fan-out** is for breadth tasks (the same analysis across many independent items) only, never a standing mode. Pause and prompt for a toggle at every transition, and **wait for the actual `/effort` command to land** — the agent cannot toggle its own settings (RE1–RE3).

- **Tier 1 — Max, STOP and request it:** phase planning, Closeout synthesis, architectural decisions across files, non-obvious debugging, any task with multiple valid approaches whose choice has lasting consequences. State it, wait for the toggle, and after the task remind the developer that Max is session-only.
- **Tier 2 — recommend xHigh:** multi-file features (3+ files coordinated), complex logic with edge cases, comprehensive test suites, uncertain-approach tasks.
- **Tier 3 — proceed at the baseline:** single-file clear-requirements work, boilerplate, terminal commands, small edits/renames/config.
- **Breadth:** when a breadth-shaped stretch appears, prompt for Ultracode/Workflow rather than grinding serially (RE2) — and the "is this actually breadth?" judgment is itself a Max call.

## Session context budget

Keep sessions from bloating: a large accumulated context taxes every turn and is costly and lossy on a cache miss or auto-compaction. `ACTIVE_PHASE.md` + per-task commits make any task boundary a clean handoff to a fresh session. **At every task handoff, state the current context % (from your status line / the harness's context indicator) and give a fresh-session recommendation**, weighted by four factors: current %, the remaining tasks' `load:` buckets, proximity to Closeout (finish a nearly-done phase warm for a richer synthesis), and whether a heavy task can be offloaded to a sub-agent instead of resetting. Guidance bands: do not reset below ~30%; reset at the next boundary in the ~40–50% zone if remaining work would carry you well past 60%; by ~60% reset now unless within a task or two of Closeout. The developer starts the fresh session; the agent only flags it. Full rule and the `load:` buckets: `docs/reasoning-guide.md`.

---

## Closeout Protocol

When the developer confirms a phase milestone (against its machine-checkable gate): **invoke `/closeout` — it carries the full protocol.**

The shape, so it survives even if the skill is unavailable: verify every checkbox (PR7) → demonstrate the milestone with its observable proof and get explicit confirmation (the second gate) → 🟡 confirm `/effort max` (Closeout is Tier-1) → propose new rules (PR10) → write `ledger/Closeout_[N].md` per the template, ending with the `## Plain Summary`, and append ratified rules to `RULEBOOK.md` §Phases → sweep agent state (`bash tools/sync-agent-state.sh`, HG8) and `git mv ledger/ACTIVE_PHASE.md ledger/archive/Worklog_[N].md` (archive, don't delete) → commit (the developer pushes).

End the message with the plain summary as the last words, then **🛑 HARD STOP** — do not preview the next phase, do not continue. The next phase gets a fresh session.

---

## Project-Specific Constraints

- **Document disabled logic** with the structured comment: `// DISABLED: [name] — [date/phase] / Original intent / Why disabled (evidence) / Re-enable if [condition]` (HG3).
- **Reasoning check** before each Kickoff and every task hand-off (RE1); annotate every plan task with its effort.
- **The compounding loop** (CK4): consult `docs/{{PLAYBOOK_NAME}}` before recurring work; feed the generalizable lesson back into both the playbook and the tooling after — especially after a hard-won win.
- **Keep `docs/runbook.md` current** in the same change as any tooling/env/hook/path change (HG7).
- **Clarify a misconception before a costly/hard-to-reverse action**; **justify a new tool's delta before adopting it** (memory-ratified; §Standing).
{{GENERATED_CONSTRAINTS}}

---

## Environment

{{ENVIRONMENT}}

- **Agent state is repo-self-contained** (HG8): memory in `.agent-state/memory/` (via `autoMemoryDirectory` in `.claude/settings.local.json`), transcripts auto-copied by the SessionEnd hook, `tools/sync-agent-state.sh` swept at every phase boundary. `.agent-state/` is private-repo-only.
- **No system temp** (HG4): all scratch lives under the repo (`.run/`, gitignored).
- **Phase protocols ship as skills**: `/kickoff`, `/closeout`, `/checkpoint`, `/rules-check` live at `.claude/skills/` and are committed with the repo, so they arrive with a clone. They carry the full protocol detail on demand; this file carries the fail-safe shape.

---

## Reminders

- `CHARTER.md` is permanent and static — never edit it. Current state = `RULEBOOK.md` (rules) + `ledger/` (build history + in-flight phase).
- All Closeout files are kept for the life of the project; none are discarded.
- The Closeout file is the deliverable that ends a phase. After it lands, a fresh session reconstructs full state by reading the charter + rulebook + all Closeouts.
