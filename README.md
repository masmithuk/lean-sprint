# lean-sprint

Role-based Claude skills for agile teams, built for low token spend. Humans do context-heavy work; AI does bounded tasks. Tool-agnostic: teams set tracker, formats and standards in `TEAM.md`.

Working on this repo with Claude? `CLAUDE.md` is the index.

## What it does

Most AI cost comes from long sessions re-reading big contexts: agent loops, "fix until green", exploring code. lean-sprint avoids that by splitting the work:

- **Humans** decide, explore, narrow bugs, run builds and review.
- **AI** does short tasks with a clear finish: a story in, criteria out; one function in, code out.
- Each command picks its own cheap model, does one job and stops. Nothing runs unless you type it.

Works for a solo project (e.g. a Unity game) or a team (e.g. a web app with PO, BA, designer, devs, QA).

## Available commands

Type commands as `/lean-sprint:<name>`.

| Role | Command | In → out |
|---|---|---|
| Everyone | `/setup` | Your answers → `TEAM.md` (tracker, formats, test framework). Run once per project |
| Everyone | `/brief` | Your answers (one question at a time) → `PROJECT.md`: goal, users, features, rules, constraints, out of scope |
| PO | `/po-story` | `PROJECT.md` → stories with rules, size S/M/L, suggested priority + reason. `tracker: none` → `BACKLOG.md` (with empty points, status, sprint for you); GitHub → issues after your yes; else paste into your tracker |
| Everyone | `/handoff` | Work item → handoff note (`shape-dev`, `dev-qa`, `qa-dev`) |
| Everyone | `/standup` | Tracker + commit titles → your yesterday, today, blocked. `team` → everyone, blockers first; `team message` → text to paste. Sends nothing |
| BA | `/ba-criteria` | All open stories, some IDs, or pasted text → acceptance criteria + gaps list; saved only after your yes |
| BA | `/ba-gaps` | Story, criteria, designs → missing rules and edge cases |
| Designer | `/design-handoff` | Story + criteria (or story ID) → names, states, feedback and questions the criteria lack. Text only; you sketch. Saved only after your yes |
| Architect | `/arch-decide` | `PROJECT.md` + story rules → decisions to choose → `ARCHITECTURE.md`. Never reads code |
| Dev | `/dev-plan` | Story + criteria + design handoff → ordered tasks (one file, one function), ready for `/dev-task`. Reads file names (or paste them), never opens files. You confirm; saved on the story after a yes |
| Dev | `/dev-task` | One named function + its files → code on a story branch and how to check it; commits after your yes |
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

One small feature, one fresh session per step. Designing and building it yourself? Follow the [solo route](WORKFLOW.md#solo-route).

1. **Shape:** `/lean-sprint:po-story`, then `/lean-sprint:ba-criteria` (all open stories) or `/lean-sprint:ba-criteria S1`. Answer its gaps, sketch, `/lean-sprint:ba-gaps S1`, then `/lean-sprint:handoff shape-dev`.
2. **Plan:** once per project, `/lean-sprint:arch-decide` and choose. Then `/lean-sprint:dev-plan S1` (no code yet: add "new project"). Confirm or edit the task list.
3. **Build:** run each `/lean-sprint:dev-task` line from the plan; it creates new files.
4. **Run it (you):** play or run it. Error? Narrow it to the line, then `/lean-sprint:dev-ask`.
5. **Test:** `/lean-sprint:dev-tests`, then run the tests yourself.
6. **QA:** `/lean-sprint:qa-cases`; anything broken → `/lean-sprint:qa-bug`.

## Keep costs down everywhere

Add the [cost guard](docs/cost-guard.md) rule to your Claude settings and `~/.claude/CLAUDE.md`. Claude then warns before expensive tasks and asks before using a pricier model than needed.

## Learn more

| Read | For |
|---|---|
| [ROLES.md](ROLES.md) | Each role: human vs AI tasks, all commands |
| [WORKFLOW.md](WORKFLOW.md) | Flow, handoffs, team rules, `TEAM.md` |
| [docs/](docs/) | Why we decided things, cost, testing, roadmap |

## Other skills that pair well

Install single skills, not packs: packs load every description into every session and some start subagents. Links unverified; check each first.

| Source | Use | Avoid |
|---|---|---|
| [anthropics/knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) | PO/PM specs, roadmaps; design (accessibility, UX writing, handoff); engineering (debug, ADRs, deploy checklist) | Whole-plugin installs |
| [mattpocock/skills](https://github.com/mattpocock/skills) | `to-tickets`, `pr`, `grill-me`, `domain-modeling`, `tdd`, `setup-pre-commit`, `git-guardrails-claude-code` | `code-review`, `wayfinder`, `implement`, `claude-handoff` (agents, long runs) |
| [mattpocock/skills](https://github.com/mattpocock/skills) `grill-with-docs` | Heavier alternative to `/brief`: same interview, adds ADRs and a glossary | Using it alongside `/brief` for the same project |
| [poteto/noodle](https://github.com/poteto/noodle) | `adversarial-review`, `unslop`, `ts-best-practices`, `debugging` | `adversarial-review` until cost checked |
| [CrashBytes/claude-role-skills](https://github.com/CrashBytes/claude-role-skills) | Reference for PO, Scrum Master commands | Auto-activating skills |

MIT licence.
