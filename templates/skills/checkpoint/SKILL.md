---
name: checkpoint
description: Close a completed task — write its rich checkpoint into ACTIVE_PHASE.md, commit the task and the checkpoint together, state the context % with a fresh-session recommendation, and restate the NEXT task with its effort level.
---

# Task Checkpoint (PR4 + RE1)

Runs at every task close, before anything else. Assume every task boundary might be the handoff to a fresh session — because it might be.

## 1. Write the rich checkpoint FIRST

Append the entry to the **Per-task checkpoint log** in `ledger/ACTIVE_PHASE.md` before committing. **2 to 4 sentences, not one line:**

- what the task did,
- the key decision and **why**,
- any deviation from the plan,
- any gotcha or finding worth remembering,
- plus: `Verified: [the observable result]` and `Context after: [~% or the load bucket that actually landed]`.

Write every entry as if this task is the last thing before a fresh session picks the phase up, because it might be — the final session synthesises the Closeout's what-and-why from this log, the commits, and the code, so the reasoning that would otherwise live only in this session's conversation has to be captured here now (CK5).

Keep it concise: push long evidence, logs, or code dumps into the commit body or the playbook, **never here** — this file reloads at every session start.

Also update in the same edit: tick the task `[x]` in the checklist, and move the **NOW** / **NEXT** pointers. When every checklist task is done but the phase milestone is not yet met, write `REPLAN (Plan mode + Max)` as NEXT so a fresh session prompts for a continuation plan within this phase instead of resuming execution.

## 2. Commit the task and the checkpoint together

One git commit containing the task's changes AND the checkpoint entry; the message names the task. Never interleave tasks; never batch multiple tasks into one commit. No AI-attribution trailer (HG5). The developer pushes (HG6).

## 3. State the context % and the reset recommendation

State the current context % (from your status line / the harness's context indicator) and give a fresh-session recommendation weighted by four factors (`docs/reasoning-guide.md`, "Session context budget"): current %, the remaining tasks' `load:` buckets, proximity to Closeout, and whether a heavy task can be offloaded to a sub-agent instead of resetting.

**The bands (guidance, not hard gates):**
- **Below ~30%:** do not reset — session-start cost and lost live nuance outweigh the saving.
- **~40–50%:** the reset zone. If the remaining tasks' `load:` buckets would carry you well past 60%, checkpoint and go fresh. This is the sweet spot.
- **~60%:** reset now, at the next boundary — unless you are within a task or two of Closeout, in which case finish warm for a better synthesis.

Phrase it concretely, e.g. *"at 47% with two `load:L` tasks left — recommend a fresh session for the next one"* or *"at 63% but only a `load:S` task then Closeout — worth finishing warm."* **The developer decides and starts the fresh session; the agent only flags it.**

## 4. Restate the NEXT task and its effort

Name the single NEXT task and its recommended effort level per `docs/reasoning-guide.md` (RE1). If it differs from the current level, **STOP, prompt for the toggle, and WAIT for the actual `/effort` command to land** (RE3) — never roll into the next task at the wrong level. Then continue autonomously (PR5).

Every 4 completed tasks, run `/rules-check` before continuing (PR6).
