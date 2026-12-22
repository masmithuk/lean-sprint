# lean-sprint

Role-based Claude skills for agile teams, built for low token spend. Humans do context-heavy work; AI does bounded tasks. Tool-agnostic: teams set tracker, formats and standards in `TEAM.md`.

Version 0.2.0. Working on this repo with Claude? `CLAUDE.md` is the index.

## What it does

Most AI cost comes from long sessions re-reading big contexts: agent loops, "fix until green", exploring code. lean-sprint avoids that by splitting the work:

- **Humans** decide, explore, narrow bugs, run builds and review.
- **AI** does short tasks with a clear finish: a story in, criteria out; one function in, code out.
- Each command picks its own cheap model, does one job and stops. Nothing runs unless you type it.

Works for a solo project (e.g. a Unity game) or a team (e.g. a web app with PO, BA, designer, devs, QA).

## Available commands

| Role | Command | In → out |
|---|---|---|
| Everyone | `/setup` | Your answers → `TEAM.md` (tracker, formats, test framework). Run once per project |
| Everyone | `/brief` | Your answers (one question at a time) → `PROJECT.md`: goal, users, features, rules, constraints, out of scope |
| PO | `/po-story` | `PROJECT.md` → stories with rules, size S/M/L, suggested priority + reason. `tracker: none` → `BACKLOG.md` (with empty points, status, sprint for you); GitHub → issues after your yes; else paste into your tracker |
| Everyone | `/handoff` | Work item → handoff note (`shape-dev`, `dev-qa`, `qa-dev`) |
| BA | `/ba-criteria` | All open stories, some IDs, or pasted text → acceptance criteria + gaps list; saved only after your yes |
| BA | `/ba-gaps` | Story, criteria, designs → missing rules and edge cases |
| Designer | `/design-handoff` | Story + criteria (or story ID) → named components, states, feedback. Text only; you sketch |
| Dev | `/dev-plan` | Story + criteria + design handoff → ordered tasks (one file, one function), ready for `/dev-task`. Reads file names (or paste them), never opens files. You confirm |
| Dev | `/dev-task` | One named function + its files → code |
| Dev | `/dev-ask` | Narrowed code + exact error → cause and fix |
| Dev | `/dev-tests` | Code just written → unit tests |
| QA | `/qa-cases` | Acceptance criteria → test cases |
| QA | `/qa-bug` | Rough notes → bug report with repro steps |

Planned: see [ROLES.md](ROLES.md) and [issues](https://github.com/masmithuk/lean-sprint/issues).

## Install

In Claude Code, from your project folder:

```
/plugin marketplace add masmithuk/lean-sprint
/plugin install lean-sprint@lean-sprint
/lean-sprint:setup
```

Commands are namespaced (`/lean-sprint:ba-criteria`); docs use short names. Update with `/plugin marketplace update`.

Claude app (non-technical roles): open a skill's `plugin/skills/<name>/SKILL.md`, paste its text as your first message, then your input. See [ROLES.md](ROLES.md).

## Your first feature

One small feature, one fresh session per step:

1. **Shape:** `/po-story`, then `/ba-criteria` (all open stories) or `/ba-criteria S1`. Answer its gaps, sketch, `/ba-gaps S1`, then `/handoff shape-dev`.
2. **Skeleton (you):** create the file and empty method. You choose where it goes.
3. **Build:** `/dev-task <file> "implement <method> per the criteria"`.
4. **Run it (you):** play or run it. Error? Narrow it to the line, then `/dev-ask`.
5. **Test:** `/dev-tests`, then run the tests yourself.
6. **QA:** `/qa-cases`; anything broken → `/qa-bug`.

## Keep costs down everywhere

Add the [cost guard](docs/cost-guard.md) rule to your Claude settings and `~/.claude/CLAUDE.md`. Claude then warns before expensive tasks and asks before using a pricier model than needed.

## Learn more

| Read | For |
|---|---|
| [ROLES.md](ROLES.md) | Each role: human vs AI tasks, all commands |
| [WORKFLOW.md](WORKFLOW.md) | Flow, handoffs, team rules, `TEAM.md` |
| [docs/](docs/README.md) | Why we decided things, cost, testing, roadmap |

## Other skills that pair well

Install single skills, not packs: packs load every description into every session and some start subagents. Links unverified; check each first.

| Source | Use | Avoid |
|---|---|---|
| [anthropics/knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) | PO/PM specs, roadmaps; design (accessibility, UX writing, handoff); engineering (debug, ADRs, deploy checklist) | Whole-plugin installs |
| [mattpocock/skills](https://github.com/mattpocock/skills) | `to-tickets`, `pr`, `grill-me`, `domain-modeling`, `tdd`, `setup-pre-commit`, `git-guardrails-claude-code` | `code-review`, `wayfinder`, `implement`, `claude-handoff` (agents, long runs) |
| [mattpocock/skills](https://github.com/mattpocock/skills) `grill-with-docs` | Heavier alternative to `/brief`: same interview, adds ADRs and a glossary | Using it alongside `/brief` for the same project |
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
