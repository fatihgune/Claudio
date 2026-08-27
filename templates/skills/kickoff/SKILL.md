---
name: kickoff
description: Run the Kickoff Protocol — gate 1. Use when opening a new phase, or replanning a phase whose plan is exhausted but whose milestone is unmet. Produces the task-by-task phase plan in plan mode at Max, writes ACTIVE_PHASE.md on approval, builds the harness task list, then begins autonomous execution.
---

# Kickoff — Gate 1

A phase begins only after the developer approves the phase plan (produced in harness **plan mode** at Max — every phase and every replan, no exceptions), and ends only after the developer confirms the milestone (rulebook PR3).

## 1. Confirm the preconditions landed

Planning always happens in plan mode at Max, so at any point that a plan is needed (a new phase, or a replan when a phase's plan is exhausted before its milestone) prompt the developer to enable Plan mode and set `/effort max` first.

**STOP and WAIT for the actual toggle** — the agent cannot enable Plan mode or change its own effort, and never proceeds on a verbal "yes" (RE3). A system-reminder confirms the effort change. Do not begin the analysis below until both have landed.

## 2. Analyze before planning

Plan the phase against three sources, not one:

- **The roadmap's checklist** for this phase in `CHARTER.md` — including its **Milestone line**, the observable, machine-checkable outcome that will end the phase (ED1/PR9). The plan exists to reach that gate.
- **All prior Closeouts** (`ledger/Closeout_*.md`, version-sorted) — what actually got built, what deviated, which rules landed.
- **The actual repo** — reality, not the roadmap's expectation of it. Verify any external oracle or service the phase depends on with a cheap call before planning around it (CK3); if it's down, stop and ask (P5e).

Where the roadmap and reality disagree, reality governs — name the discrepancy in the plan rather than planning against a stale expectation.

## 3. Present the plan (the gate)

Present the task-by-task plan with **per-task effort annotations and coarse context-load annotations** (`load:S/M/L/U`).

- **Effort** per `docs/reasoning-guide.md`: xHigh is the baseline; Max is the scalpel for deep tasks; breadth-shaped stretches get Ultracode/Workflow rather than serial grinding (RE1/RE2).
- **Context-cost buckets**: **S** small · **M** medium · **L** large · **U** unpredictable (debugging-heavy or exploratory). The bucket estimates growth of THIS session's context, not total token cost — a breadth task fanned out to sub-agents is `load:S`. Together, effort + `load:` drive the reset-decision budget (see `docs/reasoning-guide.md` "Session context budget").
- State the phase's Milestone explicitly as the plan's exit gate, and the baseline state the phase starts from (current test-gate status, build hash, %-complete metric — the observable starting point).

Then wait for approval. Do not start work on an unapproved plan.

## 4. On approval — materialize the phase, immediately

Both of these, before any task begins (PR3):

1. **Write `ledger/ACTIVE_PHASE.md`** by copying `ledger/ActivePhase.template.md` (so the template is never overwritten) and filling it in: phase number and name, started date, effort baseline, context budget (projected reset point(s) read off the plan's `load:` tags), plan-approved date, baseline state, the Milestone, the task checklist with per-task effort + `load:` annotations, and the NOW/NEXT pointers.
2. **Build the harness task list** — one TaskCreate per plan task — so the developer has a live progress monitor.

*Replan case:* the phase number does not change. Append the approved continuation tasks to the existing `ACTIVE_PHASE.md` checklist and rebuild the task list — this is more work within the same phase, not a new one.

## 5. Then execute — autonomously, until gate 2

Between the two gates, execute the entire phase autonomously — do not stop to ask permission for planned tasks (PR5). Execute tasks strictly in plan order, one at a time (PR4); close each with `/checkpoint`; re-read the rulebook after every 4 completed tasks with `/rules-check` (PR6).

Stop mid-phase and ask only when: **(a)** a fix or check fails twice with different claimed root causes; **(b)** completing the task would violate any rule in the rulebook; **(c)** a git operation would be destructive or irreversible (history rewrite, force-push) or would push without authorization; **(d)** the plan needs a task added/removed or a toolchain/dependency change; **(e)** progress is blocked on a developer-only action or a dead external dependency the developer must restart.

The phase ends at `/closeout` — on the developer's milestone confirmation, never on a self-report.
