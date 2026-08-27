# ledger/ — the append-only build history

This directory is the project's living record. Three artifact types, distinct roles:

## `Closeout_[N].md` — the synthesis (append-only, kept forever)

One per completed phase, written at the confirmed milestone (`Closeout.template.md`). **In the Session Start load order** — read in numeric order every session to reconstruct build history, current version, and each phase's added rules. Never edited after commit; never discarded. A complete synthesis in its own right — written as if the worklog will never be read.

## `ACTIVE_PHASE.md` — the in-flight working file (transient)

Copied from `ActivePhase.template.md` at Kickoff; holds the approved plan, per-task progress log, and blockers. **In the load order** while it exists (it doesn't exist between phases). The crash/compaction recovery point — updated after every task, committed with that task's work (PR4). At phase close it is absorbed into the Closeout and archived (below).

## `logs/Worklog_[N].md` — archived worklogs (on-demand only)

At phase close, `ACTIVE_PHASE.md` is `git mv`'d here (converted to a posterity log, never deleted). **Deliberately OUTSIDE the Session Start load order** — the filename doesn't match the `Closeout_*.md` glob, by design. Auto-reading these would re-bloat context with exactly the granular detail the Closeout compresses away. **Consult on demand only** — when researching how a specific past mechanism or decision actually worked. Check a worklog before reaching for external research (a prior session may have already solved it).

## Load order summary (Session Start Protocol)

```
CHARTER.md  →  RULEBOOK.md  →  ledger/Closeout_*.md (version-sorted)  →  ledger/ACTIVE_PHASE.md (if present)  →  docs/reasoning-guide.md
                                                                                                ^ NEVER ledger/archive/
```

**Read Closeouts in version/natural numeric order (`sort -V` semantics), NOT lexical/glob-default order.** With decimal sub-phases this matters: lexically, `Closeout_5.md` sorts *after* `Closeout_5.9.md` (because after "5." the char 'm' > '9'), which would load Phase 5 out of sequence. Version sort puts `Phase5` before `Phase5.5` correctly. Any project with an integer phase plus decimal sub-phases hits this.

## Numbering

Phases are numbered by the roadmap; half-phases (`Phase3_5` / `Phase3.5`) and generation labels are fine as long as numeric sort still reflects chronology. A migration into this system is recorded as a normal phase in the project's own numbering (see `docs/claudio.md` Mode 4). Record any numbering anomaly (a skipped or inserted phase) in the affected Closeout rather than renumbering history.
