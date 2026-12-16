# lean-sprint

Small, role-based Claude skills for an agile team, built to keep token spend low.
Humans do the context-heavy work. AI gets short, bounded tasks with a clear finish.

Tool-agnostic: no Jira, GOV.UK or stack assumptions. Teams set their own in `TEAM.md`.

Working on this repo with Claude? `CLAUDE.md` is the index every session loads.

**Status:** docs and scaffold only. No skills built yet.

## Start here

| Read | For |
|---|---|
| [ROLES.md](ROLES.md) | Your role: when to use which command |
| [WORKFLOW.md](WORKFLOW.md) | The flow, handoffs, team rules, `TEAM.md` |
| [docs/SKILL-CONVENTIONS.md](docs/SKILL-CONVENTIONS.md) | Rules for writing and testing a skill |
| [docs/](docs/README.md) | Why and what we decided (cost guide, ADRs) |

## Install (once skills exist)

```
/plugin marketplace add masmithuk/lean-sprint-
/plugin install lean-sprint@lean-sprint
```

Commands are namespaced: `/lean-sprint:ba-criteria`. ROLES.md uses the short names.
Then run `/lean-sprint:setup` once per project.

## Use existing skills instead of rebuilding

Link, don't copy. Install single skills, not whole packs: packs load every description into every session, and some start subagents. Check each before use; links not yet verified.

| Source | Use for | Avoid |
|---|---|---|
| [anthropics/knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) | PO/PM specs and roadmaps, design (accessibility, UX writing, handoff specs), engineering (debug, ADRs, deploy checklist) | Whole-plugin installs |
| [mattpocock/skills](https://github.com/mattpocock/skills) | `to-tickets`, `pr`, `grill-me`, `domain-modeling`, `tdd`, `setup-pre-commit`, `git-guardrails-claude-code` | `code-review`, `wayfinder`, `implement`, `claude-handoff` (agents or long runs) |
| [poteto/noodle](https://github.com/poteto/noodle) | `adversarial-review`, `unslop`, `ts-best-practices`, `debugging` | Check `adversarial-review` cost first |
| [CrashBytes/claude-role-skills](https://github.com/CrashBytes/claude-role-skills) | Reference for PO and Scrum Master commands | Auto-activating skills |

## Layout

```
.claude-plugin/marketplace.json
plugin/.claude-plugin/plugin.json
plugin/skills/<name>/SKILL.md      one per command in ROLES.md
docs/
ROLES.md  WORKFLOW.md
```
