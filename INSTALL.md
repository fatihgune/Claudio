# INSTALL.md — Claudio Installer

> **For the human:** copy the `Claudio/` folder into your project's root, open Claude Code there, and say: **"Read INSTALL.md and do it."** Expect a handful of permission prompts (file writes; a few under `~/.claude`) — approve them, or choose "allow edits this session" when offered. Everything else below is for the agent.

---

## §0 — Execution contract (agent: read this first, follow it exactly)

1. **You are Claude Code, running from the target project's root**, with this package at `./Claudio/` (if the folder is elsewhere, resolve `PKG=<its path>` once and use it throughout; all snippets below assume `PKG="./Claudio"`). Quote every path — several contain spaces.
2. **If you are in plan mode:** your plan is exactly *"execute INSTALL.md §1–§9 in order."* Present that, get approval, execute. **Do not redesign, reorder, or 'improve' these steps** — they encode hard-won fixes (version-sorted load order, alternate-heading rule sweeps, placeholder classes) that a redesign would lose.
3. **Copy templates verbatim.** Files are materialized with `cp`, then placeholders are filled with the Edit tool. **Never retype a template's body from memory** — paraphrase drift is the most likely silent failure. Placeholders come in two classes: **copy-time** (`{{PROJECT_NAME}}`, `{{INSTALL_DATE}}`, names/taglines — fill during §3–§5) and **generation-time** (`{{PER_PHASE_MAP}}`, `{{PINNED_CONTEXT}}`, ops build/run/test commands, `{{DOMAIN_FAILSAFES}}`, `{{GENERATED_CONSTRAINTS}}`, `{{ENVIRONMENT}}` — fill during §8). The §9 audit catches any leftovers.
4. **Every step self-verifies** (the ✓ line). If a verification fails: STOP, report exactly what failed, and wait — do not improvise around it.
5. **Idempotent:** every step begins with an existence check and a SKIP branch — re-running this file after a crash is safe and resumes where it left off (the §2 checklist is the resume pointer).
6. Git: commits add **only the files this installer created or moved, by explicit path** (never `git add -A` — the target repo may have unrelated dirty state). **No `Co-Authored-By`/AI-attribution trailers. Never push** — the developer pushes.
7. The developer answers questions once at §1 (path choice) and once at §5 (the dev interview); the generation/migration step (§8) is interactive by design. Everything else runs without prompts.

---

## §1 — Detect the install path & confirm

1. Verify you are in a git repo (`git rev-parse --show-toplevel`); if not, ask the developer — recommend `git init` (the system's history/recovery model assumes git).
2. Inventory the repo (excluding `Claudio/` and `.git/`):
   - An existing project-context file (any `*ProjectContext*.md`, `*Project_Context*.md`, or similar) **or** any per-phase record files anywhere (`Closeout_*`, or whatever naming convention an older methodology used for them) → **Path C — migrate/upgrade** (the common case).
   - Otherwise, meaningful source files exist → **Path B — existing code, no governance**.
   - Otherwise (effectively empty) → **Path A — new project**.
3. State the detected path, the evidence, and what will happen; **ask the developer to confirm** (one question). Record the answer.

✓ *Verify:* path chosen and confirmed; repo root resolved.

## §2 — Bootstrap the install as a phase (crash recovery)

1. `mkdir -p ledger/archive && touch ledger/archive/.gitkeep`
2. `cp "$PKG/templates/ledger-README.md" ledger/README.md` · `cp "$PKG/templates/ActivePhase.template.md" ledger/` · `cp "$PKG/templates/Closeout.template.md" ledger/`
3. Create `ledger/ACTIVE_PHASE.md` from the template. Phase name: Path A/B → **"Phase 0 — Governance install & charter"**; Path C → **the migration interphase** — version-sorted **after the latest completed phase and before the next planned one** (e.g. latest 9.2, next-planned 9.3 → this phase is **9.2.5**; find the latest with `ls ledger/Closeout_*.md | sort -V | tail -1` after §3's moves — provisional name now, finalize after §3). Task checkboxes = §3 through §9 of this file. Tick each as it completes — this is the crash-resume pointer.

✓ *Verify:* the five files exist; `ACTIVE_PHASE.md` lists the install checkboxes.

## §3 — Governance file moves (Path C) / layout (all paths)

**Path C only:**
1. **Scan** for governance artifacts: old context file(s), `Closeout_*` (any naming/location), checkpoint/lost-session artifacts, domain reference docs sitting in the repo root, legacy memories under `~/.claude/projects/<this repo's slug>/memory/`.
2. **Present the inventory + proposed mapping — one confirmation:** Closeouts → `ledger/` with separators normalized to dots (`Phase5_7` → `Phase5.7`); domain docs → `docs/`; junk/lost-session artifacts → `_migration/` (quarantine, never delete); old context → `<name>.md-superseded`.
3. Execute via `git mv` (history preserved). Record the mapping table (it goes in the migration Closeout).

✓ *Verify (Path C):* `ls ledger/Closeout_*.md | sort -V` orders correctly — **an integer phase must precede its decimal sub-phases** (`Phase5.md` before `Phase5.5.md`; lexical order gets this wrong — if your listing tool shows `Phase5.md` after `Phase5.9.x.md`, that's display order, the LOAD order must be version order). *Confirm your platform has version sort first — `printf 'Phase5\nPhase5.5\n' | sort -V` should put `Phase5` first; if `-V` is unsupported, drop the shell sort and order the files yourself by comparing phase numbers numerically, which is what the load order actually requires.* `git log --follow` on one renamed file shows pre-move history; old context ends in `-superseded`.

**All paths:** `mkdir -p docs tools .run .agent-state/memory .agent-state/transcripts`

## §4 — Docs layer, rulebook, skills, tools, gitignore

1. `cp "$PKG/Claudio.md" docs/claudio.md` *(the methodology survives package deletion)*
2. `cp` + fill **copy-time** placeholders (Edit tool; `{{PROJECT_NAME}}`, `{{INSTALL_DATE}}` = today, playbook `{{DOMAIN}}` = the project's recurring craft):
   - `"$PKG/templates/reasoning-guide.template.md"` → `docs/reasoning-guide.md`
   - `"$PKG/templates/playbook.template.md"` → `docs/<project>-playbook.md` (name it for the domain)
   - `"$PKG/templates/runbook.template.md"` → `docs/runbook.md`
   - `"$PKG/templates/RULEBOOK.seed.md"` → `RULEBOOK.md`
3. **Skills layer:** `mkdir -p .claude/skills && cp -r "$PKG/templates/skills/." .claude/skills/` — the phase protocols as slash commands (`/kickoff`, `/closeout`, `/checkpoint`, `/rules-check`). These are **project-agnostic and carry no placeholders — copy only, never retype or adapt** (§0.3).
4. `cp "$PKG/tools/sync-agent-state.sh" tools/ && chmod +x tools/sync-agent-state.sh`
5. Append to `.gitignore` (create if missing):
   ```
   # Claudio
   .run/
   Claudio/
   ```
   *(`.agent-state/` is deliberately COMMITTED while the repo is private — it is the point of HG8. Exclude it from any public mirror. `.claude/skills/` is likewise committed — the protocols travel with the repo.)*

✓ *Verify:* the 5 installed files exist; `ls .claude/skills/*/SKILL.md | wc -l` = 4; `grep -c "{{PROJECT_NAME}}" RULEBOOK.md docs/reasoning-guide.md` returns 0 for each; `git check-ignore .run` succeeds.

## §5 — CLAUDE.md, agent-state wiring, memory seeding, dev interview

1. **CLAUDE.md:** `cp "$PKG/templates/CLAUDE.template.md" CLAUDE.md`, fill `{{PROJECT_NAME}}`/`{{PROJECT_TAGLINE}}`/`{{PLAYBOOK_NAME}}`; leave the generation-time placeholders (`{{DOMAIN_FAILSAFES}}`, `{{GENERATED_CONSTRAINTS}}`, `{{ENVIRONMENT}}`, `{{DOMAIN_SESSION_START_EXTRAS}}`) for §8. *Path B/C with a pre-existing `CLAUDE.md`:* preserve its full content under a marked `## Pre-existing instructions (merged at Claudio install)` section at the bottom; flag any conflicts to the developer.
2. **Project settings:** write `.claude/settings.json` (merge if it exists — add only missing keys):
   ```json
   { "hooks": { "SessionEnd": [ { "hooks": [ { "type": "command", "command": "bash tools/sync-agent-state.sh --hook", "timeout": 60 } ] } ] } }
   ```
   Write `.claude/settings.local.json` with the **absolute** repo path (machine-local; a fresh machine re-runs just this step — documented in runbook):
   ```json
   { "autoMemoryDirectory": "<ABSOLUTE-REPO-PATH>/.agent-state/memory" }
   ```
3. **Dev interview (fills `developer-profile`):** ask the developer, offering defaults — experience level (beginner/intermediate/advanced), domain focus, working preferences (autonomy posture, recommendation-first options, breadth fan-out welcome?). Keep it to one compact question round.
4. **Seed memories:** `cp "$PKG/memories/"*.md .agent-state/memory/` then Edit `developer-profile.md` with the interview answers (delete its instruction comments) and fill `{{PROJECT_NAME}}` in `in-repo-governance.md`. **Path C:** also run `bash tools/sync-agent-state.sh` now — it imports any legacy `~/.claude` memories to `.agent-state/memory-imported/` for manual merging (ratify still-true ones; discard the rest with the developer's OK).
5. State plainly: **seeded memories and the hook activate from the NEXT session** (settings are read at startup) — this is one reason §9 ends with a mandatory fresh session.

✓ *Verify:* `ls .agent-state/memory/*.md | grep -vc MEMORY.md` = 16 (+ any Path-C imports); both `.claude/settings.json` and `.claude/settings.local.json` parse as JSON — read each back and confirm (no interpreter dependency; macOS ships no `python3` by default, so use `python3 -m json.tool <file>` only where it happens to be installed); the `autoMemoryDirectory` value starts with `/` (or a drive letter) and ends in `/.agent-state/memory`; `developer-profile.md` has no leftover `<!-- INSTALL INTERVIEW` comment.

## §6 — User settings merge — skip-if-present

**User settings merge (`~/.claude/settings.json`):** back it up first (`cp ~/.claude/settings.json ~/.claude/settings.json.bak-<date>` if it exists). Consult `"$PKG/templates/settings.merge.json"` → `global` section. **Add a key only if absent; never overwrite an existing key; NEVER touch `model`.** Typical additions: `effortLevel: "xhigh"`, the read-only-git permissions allowlist. Validate the result parses as JSON.

*(Claudio ships no status line — the developer's own stays untouched. The effort doctrine only needs a context indicator to read; whatever provides it is fine.)*

✓ *Verify:* `~/.claude/settings.json` parses as JSON; the backup exists if the file did; report exactly which keys were added (often: none — that is success, not failure).

## §7 — Install checkpoint commit

1. Tick §2–§6 in `ACTIVE_PHASE.md`.
2. Commit **by explicit path**: the created/moved governance files (`CLAUDE.md`, `RULEBOOK.md`, `docs/…`, `ledger/…`, `tools/sync-agent-state.sh`, `.claude/settings.json`, `.claude/skills/`, `.agent-state/memory/…`, `.gitignore`, and Path C's moves/quarantine). Message: `chore: install Claudio governance` (no trailer). Do not push.

✓ *Verify:* `git status` shows no untracked governance files; the commit exists; `git log -1 --format=%B` contains no `Co-Authored-By`.

## §8 — Path execution (the interactive part — protocols live in `docs/claudio.md`)

**All paths consult the library** (`"$PKG/library/README.md"` → the query guide): install stack-matching rules, generalize right-idea/wrong-stack **lessons** (never domain bodies), record provenance on every adapted rule in rulebook §Project.

- **Path A — new project:** run **Mode 1** (docs/claudio.md): conversational 12-item intake → Gate 1 structured review → Gate 2 (🟡 Tier-1: prompt for `/effort max` and WAIT for the toggle) → generate ALL outputs per §Generation outputs: `CHARTER.md` on `"$PKG/templates/CHARTER.skeleton.md"` (machine-checkable Milestone per phase) · rulebook §Project domain rules (oracles, the ED1 gate, provenance) · CLAUDE.md generation-time placeholders · reasoning-guide `{{PER_PHASE_MAP}}` · playbook `{{PINNED_CONTEXT}}` · runbook content (build/run/test commands, env) · finalize memories.
- **Path B — existing code:** codebase recon FIRST (breadth-shaped — offer Ultracode/Workflow per RE2, wait for the toggle) → present reality findings → abbreviated intake (what is this, what changed, what's next, constraints, success) → the two gates → generate as Path A, with the charter documenting **reality as the baseline** (debts → Lessons Learned; roadmap = forward phases only).
- **Path C — migration:** run **Mode 4** steps 4–5 (docs/claudio.md): consolidate rules into the rulebook — **sweep EVERY rule-bearing heading** ("Rules Added This Phase" AND "Key Rules Confirmed"/"Architecture Decisions"/"Key technical decisions"/similar); map general legacy rules onto seeded IDs, land project rules in §Project (PJ-numbers), per-phase rules in §Phases (fresh PH-sequence, origin phases noted), retire Chat-era mechanics rules with an adaptation note → generate the NEW charter from old context + Closeouts + repo reality (abbreviated intake) → fill the generation-time placeholders (CLAUDE.md, reasoning-guide, playbook, runbook).

**Placeholder audit (F9 — required):** `grep -rn "{{" --include="*.md" .` — the ONLY acceptable hits are `docs/claudio.md` (the reference spec) and `ledger/*.template.md`. Anything else = incomplete generation → fill it before proceeding.

✓ *Verify:* charter exists with every skeleton section + Milestones; rulebook §Project is non-empty (and §Phases populated on Path C); the placeholder audit is clean; the developer has confirmed the generated charter (Gate 2's output review).

## §9 — Close the install phase (hard stop)

1. Write the Closeout (per `ledger/Closeout.template.md`): Path A/B → `Closeout_0.md`; Path C → the interphase number from §2 (e.g. `Closeout_9.2.5.md`), including the Path-C mapping table and anything flagged for the developer. End with the `## Plain Summary`.
2. `bash tools/sync-agent-state.sh` (the HG8 sweep), then `git mv ledger/ACTIVE_PHASE.md ledger/archive/Worklog_<N>.md`.
3. Commit by explicit path: `feat: Claudio installed — charter generated` (Path C: `…— migrated + charter regenerated`). Do not push — tell the developer to review and push.
4. Final message, in order: (a) the install manifest (the file list §7 committed + §9 added); (b) *"You may delete `Claudio/` from this repo (it's gitignored; keep the master copy elsewhere) — `docs/claudio.md` carries the methodology, and `.claude/skills/` carries the protocols"*; (c) *"Start a **fresh session** (memories + hooks activate at startup) and say **'Begin Phase 1'*** (Path C: *'Continue — next is Phase <N>'*)*"*; (d) the plain summary, last. Then **🛑 HARD STOP** — no previewing, no continuing.

✓ *Verify (before sending the final message):* Closeout exists; `ACTIVE_PHASE.md` is archived (not deleted); tree is clean except intentionally-uncommitted items; both commits present, trailer-free.

---

## Install manifest (what exists after a completed install)

```
CLAUDE.md                     RULEBOOK.md            CHARTER.md (generated §8)
docs/claudio.md               docs/reasoning-guide.md           docs/<project>-playbook.md    docs/runbook.md
ledger/README.md          ledger/ActivePhase.template.md   ledger/Closeout.template.md
ledger/Closeout_0.md (or the migration interphase)          ledger/archive/Worklog_<N>.md
tools/sync-agent-state.sh  .claude/settings.json        .claude/settings.local.json (machine-local)
.claude/skills/{kickoff,closeout,checkpoint,rules-check}/SKILL.md
.agent-state/memory/ (16 seeds + MEMORY.md)               .agent-state/transcripts/
.run/ (gitignored)            + Path C: ledger/Closeout_*.md (migrated), *-superseded, _migration/
```

## Troubleshooting

- **A `mcp`/oracle/service the project needs isn't reachable** → that's a Phase-1 concern, not an install blocker; note it in runbook `# TODO:`.
- **Verification failed mid-install** → fix or report; on resume, re-read `ACTIVE_PHASE.md`'s checkboxes and continue from the first unticked step (§0.5).
- **The developer wants Chat-side use** → the Chat kit is `Claudio.md` + `templates/RULEBOOK.seed.md` + `templates/CHARTER.skeleton.md` (see the meta doc's dispatch section).
