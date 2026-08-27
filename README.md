# Claudio

**An AI-driven project governance system for Claude Code.** It turns the assistant into an opinionated architect for your codebase: from a rough idea (or an existing codebase) to a fully scoped, phased, documented project — then governs the build phase by phase, with a living document system that evolves alongside the code.

The one-sentence philosophy: *a permanent charter, an append-only build history, a living rulebook, and hard stops between phases — so any fresh session, fresh machine, or fresh year can reconstruct exactly where the project is and how to work on it.*

## Install

Drop the `Claudio/` folder into your project's root, open Claude Code there, and say:

> **Read INSTALL.md and do it.**

The installer is self-verifying and idempotent — every step checks its own result, and a re-run after a crash resumes where it left off. It detects which of three paths your project needs:

| Path | When |
|---|---|
| **A — new project** | empty repo; conversational intake → two gates → generates the charter and roadmap |
| **B — existing code** | source but no governance; codebase recon first, then documents *reality* as the baseline |
| **C — migration** | already carries a context file or per-phase records under any older convention |

The install runs as its own phase, on the system's own machinery.

## How it governs

Two gates per phase, **autonomy between them**:

1. **Kickoff** — plan the phase in plan mode at max effort; every task annotated with its effort level and context-load bucket. Nothing starts without approval.
2. Execute autonomously, one task at a time. Each task closes with a rich checkpoint written to the in-flight phase file and committed alongside its code, so any task boundary is a clean handoff to a fresh session. Five enumerated conditions — and only those — stop the run early.
3. **Closeout** — only on a developer-confirmed milestone, measured against an observable, machine-checkable gate. Never a self-report. Ends with a plain-English summary and a hard stop; the next phase gets a fresh session.

The phase protocols also install as slash commands — `/kickoff`, `/closeout`, `/checkpoint`, `/rules-check` — so the full detail loads at the moment it applies rather than riding in every session's context.

## The document system

| Layer | Files | Mutability |
|---|---|---|
| 1. Entry point | `CLAUDE.md` + `.claude/skills/` | evolvable |
| 2. Charter | `CHARTER.md` — vision, decisions, architecture, roadmap | **permanent & static** |
| 3. Rulebook | `RULEBOOK.md` — every rule, full text, one home, recited every session | living (append / supersede-with-note) |
| 4. Phase record | `ledger/Closeout_[N].md` + the in-flight `ACTIVE_PHASE.md` + `ledger/archive/` | append-only |
| 5. Evolvable docs | `docs/reasoning-guide.md`, `docs/<domain>-playbook.md`, `docs/runbook.md` | evolvable |

The charter is never edited, so its wording ages by design; where documents disagree, `CLAUDE.md` and the rulebook govern. That precedence chain is what lets the system evolve without ever touching layer 2.

Agent state is repo-self-contained: memory and transcripts live in `.agent-state/`, swept at every phase boundary.

## What's in the package

```
Claudio.md          the full specification — installed to docs/ so it survives package deletion
INSTALL.md          the self-verifying installer
templates/          charter skeleton, rulebook seed, phase templates, evolvable docs, skills
library/            transferable engineering and methodology lessons, consulted at generation
memories/           working-agreement memory seeds
tools/              agent-state sweep script
```

## Claude Chat

Usable standalone: attach `Claudio.md`, `templates/RULEBOOK.seed.md`, and `templates/CHARTER.skeleton.md` to a new chat. The output is deliberately migration-ready — when the project later moves to Claude Code, the installer's migration path picks it up natively.
