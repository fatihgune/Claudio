---
name: in-repo-governance
description: This repo governs its own AI sessions via CLAUDE.md → CHARTER.md → RULEBOOK.md → ledger/; defer to that system, don't duplicate it
metadata:
  type: project
---

The **{{PROJECT_NAME}}** repo governs all AI-collaboration sessions through its own in-repo context system (installed by Claudio): `CLAUDE.md` (auto-loaded, mandates the load order + protocols) → `CHARTER.md` (permanent static charter) → `RULEBOOK.md` (every rule, full text) → `ledger/` (living build history + in-flight `ACTIVE_PHASE.md`) → `docs/` (evolvable references). **Defer to that system; do not duplicate its content in this memory directory.**

**Why:** The repo-resident context system is the single source of truth and is versioned with the code; memories are a thin, fast-loading complement (developer preferences, working agreements), not a second copy of the rules.

**How to apply:** At session start, follow `CLAUDE.md`'s Session Start Protocol (load order, recite the rulebook in full, state the next task, wait). When a durable fact belongs to the project, put it in the charter/rulebook/Closeout — not here. Keep this directory to `developer-profile` + working-agreement memories. See [[developer-profile]].
