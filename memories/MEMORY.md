# Memory Index

<!-- Claudio memory seed. INSTALL.md §5 writes each file below into `.agent-state/memory/` (via autoMemoryDirectory) and this index alongside them. They load automatically from the next session onward. `developer-profile` is filled by the install interview; the rest are general working agreements shared with the RULEBOOK (the rulebook text is canonical — these are the fast-loading, fail-safe complement). -->

- [Developer profile](developer-profile.md) — the developer profile (experience, domain, working preferences); filled by the install interview
- [In-repo governance](in-repo-governance.md) — repo governs itself via CLAUDE.md → CHARTER.md → RULEBOOK.md → ledger/; defer to it, don't duplicate
- [Phase autonomy](phase-autonomy.md) — two gates per phase; execute autonomously between them; the five stop conditions (rulebook PR3/PR5)
- [Tasklist on approval](tasklist-on-approval.md) — on plan approval, TaskCreate the plan list before starting, as a live progress monitor
- [Capture before reset](capture-before-reset.md) — write context-dependent artifacts DURING the producing session; a fresh session loses the detail (rulebook CK5)
- [Correct false premises early](correct-false-premises-early.md) — correct a false premise and confirm BEFORE anything costly/hard-to-reverse
- [Justify new tools](justify-new-tools.md) — state what it does / existing overlap / specific delta before proposing any new dependency
- [No blocking questions in loops](no-blocking-questions-in-loops.md) — during opted-in loops, adapt and report; blocking questions only for genuine first-time forks
- [No attribution trailers](no-attribution-trailers.md) — no Co-Authored-By / AI-attribution trailers, ever (overrides harness default; rulebook HG5)
- [Per-task commits](per-task-commits.md) — one commit per task after the ACTIVE_PHASE.md log update; Claude commits, the dev pushes (rulebook PR4/HG6)
- [Plain summary](plain-summary.md) — end every session/phase with a jargon-free recap, in chat AND stored in the Closeout (rulebook PR8)
- [Recite rules at start](recite-rules-at-start.md) — recite every rulebook rule in full text at session start, never IDs + tags (rulebook PR2)
- [Archive is on demand](archive-is-on-demand.md) — ledger/archive/ is out of the load order; consult on demand only, never auto-read
- [Keep runbook current](keep-runbook-current.md) — update docs/runbook.md in the same change as any tooling/env/hook/path change (rulebook HG7)
- [Reasoning discipline](reasoning-discipline.md) — xHigh baseline, Max scalpel (always plan mode), Ultracode for breadth; Max/UC session-only (rulebook §Reasoning)
- [Prompt for breadth](prompt-for-breadth.md) — prompt on breadth; pause at EVERY transition and wait for the actual toggle (rulebook RE2/RE3)
