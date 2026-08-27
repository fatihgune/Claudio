# Runbook — {{PROJECT_NAME}}

> **Evolvable reference (docs/ layer). Last revised {{INSTALL_DATE}}.** The single document a fresh session — or a fresh machine after an OS reinstall — rebuilds the working environment from. **Keep it current in the SAME change as any tooling/env/hook/path change** (rulebook HG7); it rots silently otherwise. Mark not-yet-verified items `# TODO:` and fill them the next time you run the command.

## Version pins

| Component | Version | Notes / why pinned |
|---|---|---|
| Language/runtime | {{RUNTIME}} | |
| Build tool | | |
| Test runner | | |
| Key dependencies | | |
| {{TOOL}} | | |

## Environment

- **OS / shell:** {{ENV_OS}}
- **Project root:** {{PROJECT_ROOT}}
- **Machine notes:** [cores/RAM if it affects concurrency; CI or no-CI; reinstall cadence — anything that shapes ops decisions]

## Build / run / test

```
# build
{{BUILD_CMD}}
# run
{{RUN_CMD}}
# test gate (the machine-checkable milestone gate — rulebook ED1/PR9)
{{TEST_CMD}}
```

- **The gate:** [what "green" means — modes if any (fast smoke vs full), the pinned known-failures baseline if the suite has pre-existing reds, when the slow suite is required].

## Claude Code integration (this project's agent wiring)

- **Skills:** the phase protocols are installed as slash commands at `.claude/skills/` (`/kickoff`, `/closeout`, `/checkpoint`, `/rules-check`) — in-repo and committed, so a clone has them; nothing to re-copy on a fresh machine.
- **Effort baseline:** `effortLevel: "xhigh"` in `~/.claude/settings.json` (Max/Ultracode are session-only — see `docs/reasoning-guide.md`).
- **Agent state (HG8):** memory at `.agent-state/memory/` via `autoMemoryDirectory` in **`.claude/settings.local.json`** — *this is an absolute path and is machine-local; on a fresh machine, re-point it at `<this repo's absolute path>/.agent-state/memory`.* Transcripts: the `SessionEnd` hook in `.claude/settings.json` copies them into `.agent-state/transcripts/`; `tools/sync-agent-state.sh` sweeps stragglers (run at every phase boundary).
- **MCP / hooks:** {{MCP_HOOKS}} *(any project MCP servers, session hooks, and their lifecycle — e.g. a service a SessionStart hook boots.)*

## Tooling inventory

| Tool | Location | Purpose |
|---|---|---|
| `tools/sync-agent-state.sh` | `tools/` | sweep agent state → `.agent-state/` (HG8) |
| {{TOOL_ROW}} | | |

## Backup & git posture

- Commit cadence: per completed task, after updating `ACTIVE_PHASE.md` (PR4); the developer pushes (HG6); no AI-attribution trailers (HG5).
- Generated/regenerable outputs are gitignored; decision records are committed (phase-close gitignore discipline).
- `.agent-state/` is committed while the repo is private; **excluded from any public mirror** (transcripts capture full tool output).
- {{BACKUP_NOTES}}

## Fresh-machine restore checklist

1. Clone the repo to a fast local filesystem.
2. Install the pinned toolchain (Version pins table above).
3. Merge the settings snippet into `~/.claude/settings.json` (`Claudio/templates/settings.merge.json` → `global` section). *(The skills live in-repo under `.claude/skills/` and arrive with the clone — nothing to re-copy.)*
4. Re-point `.claude/settings.local.json`'s `autoMemoryDirectory` at this clone's absolute `.agent-state/memory` path.
5. Run the test gate to confirm the environment is live.
6. {{RESTORE_EXTRAS}}
