---
name: keep-runbook-current
description: Update docs/runbook.md in the SAME change as any tooling/env/hook/path change — it's the single doc a fresh session or fresh machine rebuilds from
metadata:
  type: feedback
---

`docs/runbook.md` is the single place a fresh session — or a fresh machine after an OS reinstall — reconstructs the working environment from (build/run/test commands, env vars, version pins, MCP/hook lifecycle, agent-state wiring, data paths, backup posture). **Update the relevant section in the SAME change as any tooling/env/hook/path change.**

**Why:** It rots silently otherwise — hooks, pipeline, scripts, and backup posture drift out of the doc one small change at a time, and the gap only surfaces when someone needs to rebuild the environment. Keeping it current in-change prevents the rot. **Rulebook: HG7.**

**How to apply:** When you install/upgrade tooling, add/rename a tool, change the build/test commands or pinned versions, add/modify a hook or MCP config, or move a path — update the relevant `runbook.md` section as PART of that task, and note it in `ACTIVE_PHASE.md`. Mark not-yet-verified items `# TODO:`. See [[in-repo-governance]].
