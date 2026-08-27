# Library — Transferable Lessons

The generic engineering and methodology lessons, with all project-specific content removed. These are the durable, reusable ones; a new project starts with them instead of re-learning them.

The generic **process and governance rules** live in the rulebook seed (`templates/RULEBOOK.seed.md`, §Process through §Discipline) and the generic **working-agreement memories** live in `memories/`. This folder holds the two lesson references that complement them:

| File | Contents |
|---|---|
| `method-lessons.md` | The methodology layer: the core cross-project engineering discipline (the detailed reference for the seed's §Discipline rules, with "transfers to" guidance) plus a few higher-level patterns (adversarial verification, escalate to a tool's own source, isolated-agent economics). |
| `engineering-lessons.md` | The concrete coding layer: transferable techniques and gotchas grouped by area (general engineering, C#/.NET, data and analytics, long-running work and agents). |

Every entry is domain-neutral. Nothing here is tied to a specific project, stack, or product.

## How the installer uses it

At charter generation or migration (INSTALL.md §8), the assistant consults these lessons and installs or adapts the ones that fit the project:

1. **Match by stack.** Grep for the project's language or framework and pull the matching entries (the C#/.NET group is the richest).
2. **Match by problem shape.** Scan the lesson titles against what the project will do: simulations, data and analytics, batch or agent work, config-heavy systems, anything with a determinism or parity contract.
3. **Generalize and record.** Carry a lesson's takeaway, re-domained to the project, into the project's rulebook §Project, and note the origin with a short `adapted from library` tag.

## Growing it

When a Claudio project matures, fold its genuinely transferable, project-agnostic lessons back into these two files (never project-specific content), and keep this file's table current.
