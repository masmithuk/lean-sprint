# lean-sprint

Role-based Claude skills for agile teams, built for low token spend. Humans do context-heavy work; AI does bounded tasks. Tool-agnostic: teams set tracker, formats and standards in `TEAM.md`.

Status: docs and scaffold. No skills yet. Working on the repo with Claude? `CLAUDE.md` is the index.

| Read | For |
|---|---|
| [ROLES.md](ROLES.md) | Your role: human vs AI tasks, commands |
| [WORKFLOW.md](WORKFLOW.md) | Flow, handoffs, rules, `TEAM.md` |
| [docs/](docs/README.md) | Decisions, cost, measuring, testing, roadmap |

## Install (once skills exist)

```
/plugin marketplace add masmithuk/lean-sprint-
/plugin install lean-sprint@lean-sprint
/lean-sprint:setup        once per project
```

Commands are namespaced (`/lean-sprint:ba-criteria`); docs use short names.

## Existing skills: link, don't rebuild

Install single skills, not packs: packs load every description into every session and some start subagents. Links unverified; check each first.

| Source | Use | Avoid |
|---|---|---|
| [anthropics/knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) | PO/PM specs, roadmaps; design (accessibility, UX writing, handoff); engineering (debug, ADRs, deploy checklist) | Whole-plugin installs |
| [mattpocock/skills](https://github.com/mattpocock/skills) | `to-tickets`, `pr`, `grill-me`, `domain-modeling`, `tdd`, `setup-pre-commit`, `git-guardrails-claude-code` | `code-review`, `wayfinder`, `implement`, `claude-handoff` (agents, long runs) |
| [poteto/noodle](https://github.com/poteto/noodle) | `adversarial-review`, `unslop`, `ts-best-practices`, `debugging` | `adversarial-review` until cost checked |
| [CrashBytes/claude-role-skills](https://github.com/CrashBytes/claude-role-skills) | Reference for PO, Scrum Master commands | Auto-activating skills |

## Layout

```
CLAUDE.md  ROLES.md  WORKFLOW.md  CHANGELOG.md  LICENSE
.claude-plugin/marketplace.json
plugin/.claude-plugin/plugin.json
plugin/skills/<name>/SKILL.md    one per command
docs/                            knowledge base
tests/scripts/  tests/skills/
```

MIT licence.
