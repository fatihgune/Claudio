---
name: closeout
description: Run the Closeout Protocol — gate 2. Use when the developer confirms a phase milestone. Verifies every checkbox, demonstrates the milestone, proposes rules, writes the Closeout file, appends to the rulebook, sweeps agent state, archives the worklog, commits, and hard-stops.
---

# Phase End — Gate 2 (the Closeout Protocol)

Runs when the developer confirms a phase milestone **against its machine-checkable gate**. Only observable, machine-checkable outcomes count as success (PR9/ED1) — the gate, never judgment or self-report, is the arbiter. Never redefine a term to make a failure pass; report failures as failures, with the output.

Work the steps in order.

## 1. Verify every checkbox (PR7)

Before declaring a phase milestone reached, walk the phase checklist explicitly and verify each item — including the wiring steps that are easy to skip: registrations, config bindings, gitignore entries, doc updates, integration tasks.

## 2. Demonstrate the milestone

Demonstrate it with its observable proof (command output / hash / screenshot instruction) and get explicit confirmation — this is the second gate. A green gate is a hard precondition for closing anything.

## 3. 🟡 Confirm `/effort max`

Closeout synthesis is a Tier-1 task. Confirm `/effort max` is set and **wait for the actual toggle to land** (RE3) — never proceed on a verbal "yes". Afterward, remind the developer that Max is session-only.

## 4. Propose any new rules (PR10)

Propose new rules where corrections, repeated mistakes, or gotchas emerged this phase — each with a one-line justification. **The developer approves, modifies, or rejects each; never add one unilaterally.** Some things are deviations to record in the Closeout, not rules; and techniques belong in the playbook, norms of conduct in the rulebook.

## 5. Write the Closeout, and append the rules

Write `ledger/Closeout_[N].md` per `ledger/Closeout.template.md`, **ending with the `## Plain Summary` as its final section.** This is the durable synthesis a fresh session reads — write it as if `ACTIVE_PHASE.md` will never be read again (it is archived out of the load order). Keep it lean: non-derivable content only, target ≤30 KB; long evidence stays in the commit body or the playbook.

In the **same change**, append each ratified rule's full text to `RULEBOOK.md` **§Phases** under a `### Phase [N]` heading, numbered sequentially from PH1 (PR8 / the rulebook's Maintenance Protocol). The Closeout's "Rules Added This Phase" table keeps the origin story; the rulebook carries the operative text. No new rules ⇒ no entry.

## 6. Sweep state, archive the worklog

1. `bash tools/sync-agent-state.sh` — sweeps agent state into `.agent-state/` (HG8), run BEFORE the closeout commit.
2. `git mv ledger/ACTIVE_PHASE.md ledger/archive/Worklog_[N].md` — archive, never delete. The archived worklog is deliberately outside the Session Start load order.

## 7. Commit

Commit by explicit path (the Closeout, the rulebook, the archived worklog, `.agent-state/`). No `Co-Authored-By` or any AI-attribution trailer (HG5). **The developer pushes** — never `git push` from the agent unless explicitly directed (HG6).

## 8. Close, then stop

End the phase-close message with the **plain summary as the last words**: 2–5 sentences, plain English, defining any term you must use — what this phase WAS, WHY it was needed, and WHAT it did.

Then **🛑 HARD STOP** — do not preview the next phase, do not continue work. The next phase gets a fresh session (deliberate context hygiene).
