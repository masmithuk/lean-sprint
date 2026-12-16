# Roles

One table per role: when to use a skill, what goes in, what comes out, what it costs.

Cost: **low** = short text in, short text out. **med** = needs a few files or a long input. Nothing here is **high**. If you need that, do the narrowing yourself first (see WORKFLOW.md).

Every command reads `TEAM.md` if present (tracker, formats, standards, model). Otherwise it asks once. Override per call: `/ba-criteria format=gherkin`.

Third-party skills are marked ↗ and listed in README.md.

## Everyone

| When | Command | In → Out | Cost |
|---|---|---|---|
| First use on a project | `/setup` | 5 questions → `TEAM.md` | low |
| Passing work to another role | `/handoff <from>-<to>` | work item → handoff note | low |

## Product Owner

| When | Command | In → Out | Cost |
|---|---|---|---|
| Rough idea | `/po-story` | idea → epic + story drafts | low |
| Feedback or meeting notes | `/po-digest` | notes → themes + actions | low |
| Sprint ends | `/po-release-notes` | merged ticket list → release notes | low |

Keep human: priority and trade-offs.

## Business Analyst

| When | Command | In → Out | Cost |
|---|---|---|---|
| Story drafted | `/ba-criteria` | story → Given/When/Then | low |
| Before refinement | `/ba-gaps` | story + criteria → missing rules, edge cases | low |
| Workshop done | `/ba-notes` | raw notes → structured requirements | low |

Most valuable role for cost: sharp criteria stop dev and QA sessions guessing.

## PM / Scrum Master

| When | Command | In → Out | Cost |
|---|---|---|---|
| Weekly report | `/pm-status` | ticket export → status, risks, dependencies | low |
| Retro | `/pm-retro` | notes → themes + actions | low |
| Retro | `/pm-spend` | sprint token spend → expensive tasks, worth it? | low |
| Meetings | `/pm-agenda` | topic list → agenda + follow-up | low |

Also owns the AI budget: default model, effort, session rules.

## Designer

| When | Command | In → Out | Cost |
|---|---|---|---|
| Any UI text | `/design-copy` | screen + intent → microcopy, errors | low |
| Design ready | `/design-a11y` | design description → accessibility checklist | low |
| Design ready | `/design-handoff` | screens → named components, states, edge cases | low |

Keep human: the design work. Full-page AI prototypes are many rounds, so avoid.

## Developer

| When | Command | In → Out | Cost |
|---|---|---|---|
| New codebase | `/dev-claude-md` | answers → project instruction file | low |
| Skeleton written | `/dev-task` | one function + files given → code, then stop | med |
| Bug narrowed | `/dev-ask` | code + exact error → cause + fix | low |
| Code just written | `/dev-tests` | same-session code → unit tests | med |
| Ready to merge | `/dev-pr` | diff → PR description + how to test | low |

Avoid: "build feature X", "fix until green". You choose the files, run the build, paste back only failing lines.

## Tester / QA

| When | Command | In → Out | Cost |
|---|---|---|---|
| Criteria ready | `/qa-cases` | acceptance criteria → test cases | low |
| Need data | `/qa-data` | field rules → test data set | low |
| Bug found | `/qa-bug` | rough notes → repro, expected vs actual | low |
| One scenario | `/qa-script` | one case → one automation script | med |

Keep human: exploratory testing, triage, what to automate. Avoid: "write the full regression suite".

> In Claude Code the commands are namespaced, e.g. `/lean-sprint:ba-criteria`.
