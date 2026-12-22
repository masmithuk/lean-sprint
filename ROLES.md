# Roles

Who does each task (**Human** or AI), which command, how to run it. Commands marked ✓ are available; the rest are planned.

- Cost target: **low** = short text in/out; **med** = a few files or long input. None high: if it would be, a human narrows it first.
- Each command picks its own model and effort in Claude Code (cheapest that works).
- Commands read `TEAM.md`, else ask once. Override per call: `/ba-criteria format=gherkin`.

**Rule:** AI does every cheap step (small known input, one pass, saving its own output after a yes); expensive ones (searching code, debug loops, builds) go to a dev in one line: what, why, what to paste back (ADR 0016).

## Running a command

| You | Where | How |
|---|---|---|
| Technical (dev, tech QA) | Claude Code | Type it, pass files by path: `/dev-task src/Foo.cs "implement X per IFoo"`. Fresh session per task |
| Non-technical (PO, BA, PM, designer, manual QA) | Claude app | Pick the model named in the skill's `model:` line, paste its `SKILL.md` text from GitHub, then your input. Copy output to your tracker. Save as a Project to paste once |

Why paste: skills are manual-only (ADR 0003), so the app may not run them by name. *Untested: confirm on first skill.*

## Owners

Each output has one owner, a person, never AI, who checks it before it is used. Names: `owners` in `TEAM.md` (ADR 0024).

| Output | Owner (`owners` role) | Checks |
|---|---|---|
| `TEAM.md`, release | PM or team lead (`pm`) | Fields are true; release is ready |
| `PROJECT.md`, stories, priority | PO (`po`) | Right goal, right order |
| Criteria, gaps | BA (`ba`); PO answers rule questions | Every rule covered, no gap open |
| Sketches, design handoff | Designer (`designer`) | Every state has a design |
| `ARCHITECTURE.md` | Architect / tech lead (`architect`) | Choices fit the stories |
| Dev plan, code, unit tests | Dev on the story (`dev`) | Plan covers the criteria; code run, tests pass |
| Standup notes | Each person, own lines | Nothing missing or wrong, before it is shared |
| Code review | Another dev; solo: same person, after a break | Design, rules, access |
| Test cases, bug reports | QA (`qa`) | Every criterion tested |

## Everyone

| Task | Who | Command |
|---|---|---|
| Set conventions (tracker, formats, standards, model) | Human decides, AI writes `TEAM.md` | `/setup` ✓ low |
| Project brief: goal, users, rules, constraints | Human answers, AI writes `PROJECT.md` | `/brief` ✓ low |
| Handoff note to next role | AI drafts, sender checks | `/handoff <from>-<to>` ✓ low |
| Before standup: your yesterday, today, blocked | AI gathers, you add the rest and say it | `/standup` ✓ low |

## Product Owner

| Task | Who | Command |
|---|---|---|
| Vision, priority, trade-offs, acceptance | **Human** | |
| `PROJECT.md` → stories with rules, size, suggested priority | AI | `/po-story` ✓ low |
| Feedback/meeting notes → themes, actions | AI | `/po-digest` low |
| Merged tickets → release notes + demo script | AI | `/po-release-notes` low |

Rule questions (limits, player values, validation): BA asks (`/ba-criteria` Gaps), PO answers.

## Business Analyst

| Task | Who | Command |
|---|---|---|
| Business problem, stakeholders, rules, sign-off | **Human** | |
| Story → Given/When/Then | AI | `/ba-criteria` ✓ low |
| Missing rules, edge cases (run before refinement) | AI | `/ba-gaps` ✓ low |
| Workshop notes → requirements | AI | `/ba-notes` low |

Biggest cost saver: sharp criteria stop dev and QA sessions guessing.

## PM / Scrum Master

| Task | Who | Command |
|---|---|---|
| Delivery, risks, people, ceremonies, AI budget | **Human** | |
| Before standup: everyone, blockers first; `message` to paste | AI gathers, people talk | `/standup team` ✓ low |
| Topics → agenda, follow-ups | AI | `/pm-agenda` low |
| Retro notes → themes, incl. across sprints (`RETROS.md`) | AI | `/pm-retro` low |
| Usage report → what was expensive, worth it? | AI | `/pm-spend` low |

Planning, estimation and the standup meeting: human only (ADR 0006, 0026).

## Designer

| Task | Who | Command |
|---|---|---|
| Flows, wireframes, visual design, design system | **Human** | |
| Microcopy, error messages | AI | `/design-copy` low |
| Accessibility checklist | AI | `/design-a11y` low |
| Screens → named components, states, edge cases | AI | `/design-handoff` ✓ low |

Design questions (cues, feedback, empty and limit states): `/design-handoff` asks for the Designer, Designer answers.

Avoid AI full-page prototypes: many rounds, med–high cost.

## Architect / tech lead

Solo: you.

| Task | Who | Command |
|---|---|---|
| Choose decisions; prototype or measure uncertain ones; report what existing code decides | **Human** | |
| `PROJECT.md` + story rules → decisions with options; `ARCHITECTURE.md` after the choice; flag conflicting stories | AI suggests, human chooses | `/arch-decide` ✓ low |

## Developer

| Task | Who | Command |
|---|---|---|
| Approach, files, signatures, skeleton | **Human** | |
| Reproduce and narrow bugs | **Human** | |
| Builds, tests; paste back failing lines only | **Human** | |
| Main code review (design, rules, access); owner restates what a high-risk change does before merge | **Human** | |
| Rename, extract, move | **IDE tools** (0 tokens) | |
| CLAUDE.md for a project | AI drafts, dev checks | `/dev-claude-md` low |
| Story + criteria + handoff + file names → ordered one-function tasks | AI drafts, dev confirms | `/dev-plan` ✓ low |
| One named function, files given | AI | `/dev-task` ✓ med |
| Narrowed code + exact error → cause, fix | AI | `/dev-ask` ✓ low |
| Unit tests for code just written | AI | `/dev-tests` ✓ med |
| Diff → PR description, how to test | AI | `/dev-pr` low |

Never "build feature X" or "fix until green". Repeat changes: do one by hand, then script it.

## Tester / QA

| Task | Who | Command |
|---|---|---|
| Strategy, exploratory, triage, what to automate | **Human** | |
| Criteria → test cases | AI | `/qa-cases` ✓ low |
| Field rules → test data | AI | `/qa-data` low |
| Notes → bug report with repro | AI | `/qa-bug` ✓ low |
| What to automate, framework, page objects/fixtures | **Human** | |
| Record a flow as a first script | **Codegen tool** (e.g. Playwright, 0 tokens) | |
| Run suites in CI | **CI** (0 tokens) | |
| One manual case → one automated test, using existing page objects | AI | `/qa-script` med |
| UI changed: old selectors + new DOM snippet → updated selectors | AI | `/qa-selectors` low |
| One flaky test + failure output → likely cause, fix | AI | `/qa-flaky` med |

Never "write the full regression suite" or "fix all flaky tests". One test per session.
