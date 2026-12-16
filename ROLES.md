# Roles

Per role: who does each task (**Human** or **AI**), which command handles the AI part, and how to run it.

- Cost: **low** = short text in, short text out. **med** = a few files or long input. Nothing is high. If it would be, a human narrows it first (WORKFLOW.md).
- Commands are namespaced in Claude Code (`/lean-sprint:ba-criteria`). Short names used here.
- Every command reads `TEAM.md` if present, else asks once. Override per call: `/ba-criteria format=gherkin`.
- Third-party skills that cover more: see README.md.

## How to run a command

| You are | Where | Do this |
|---|---|---|
| **Technical** (dev, tech QA) | Claude Code, terminal or IDE | Type the command. Pass files by path: `/dev-task src/Foo.cs "implement X per IFoo"`. Start a fresh session per task |
| **Non-technical** (PO, BA, PM, designer, manual QA) | Claude app (not Claude Code) | Open the skill's `SKILL.md` on GitHub, copy its text, paste it as your first message, then paste your input. Copy the output into your tracker. Tip: save it as a Project or saved prompt so you paste once |

Same instructions, same output. Why paste and not ask by name: skills are manual-only (ADR 0003), so the app may not run them on request. *(Test on the first skill; if uploaded skills can be run by name in the app, update this.)*

## Everyone

| Task | Who | Command |
|---|---|---|
| Set team conventions (tracker, formats, standards, model) | Human decides, AI writes `TEAM.md` | `/setup` (low) |
| Write the handoff note for the next role | AI drafts, sender checks | `/handoff <from>-<to>` (low) |

## Product Owner

| Task | Who | Command |
|---|---|---|
| Vision, priority, trade-offs, accepting work | **Human** | none |
| Rough idea → epic and story drafts | AI | `/po-story` (low) |
| Feedback or meeting notes → themes and actions | AI | `/po-digest` (low) |
| Merged tickets → release notes | AI | `/po-release-notes` (low) |

Technical: nothing extra. Non-technical: paste ideas or notes, copy results into the backlog.

## Business Analyst

| Task | Who | Command |
|---|---|---|
| Understand the business problem, talk to stakeholders, own the rules | **Human** | none |
| Story → Given/When/Then criteria | AI | `/ba-criteria` (low) |
| Find missing rules and edge cases | AI | `/ba-gaps` (low) |
| Workshop notes → structured requirements | AI | `/ba-notes` (low) |
| Sign off criteria | **Human** | none |

The biggest cost saver: sharp criteria stop dev and QA sessions guessing. Run `/ba-gaps` before refinement.

## PM / Scrum Master

| Task | Who | Command |
|---|---|---|
| Delivery, risks, people, running ceremonies | **Human** | none |
| Set the team AI budget and conventions | **Human** | none |
| Ticket export → status, risks, dependencies | AI | `/pm-status` (low) |
| Topics → agenda and follow-ups | AI | `/pm-agenda` (low) |
| Retro notes → themes and actions | AI | `/pm-retro` (low) |
| Sprint token spend → what was expensive, was it worth it | AI | `/pm-spend` (low) |

Ceremonies: AI preps refinement, retro and demo only; planning, standup and estimation stay human. See [docs/ROADMAP.md](docs/ROADMAP.md).

## Designer

| Task | Who | Command |
|---|---|---|
| UX flows, wireframes, visual design, design system | **Human** | none |
| Microcopy and error messages | AI | `/design-copy` (low) |
| Accessibility checklist against a design | AI | `/design-a11y` (low) |
| Screens → named components, states, edge cases for devs | AI | `/design-handoff` (low) |

Don't use AI for full-page prototypes: many rounds, medium to high cost.

## Developer

| Task | Who | Command |
|---|---|---|
| Choose approach and which files change; write signatures and skeleton | **Human** | none |
| Reproduce and narrow a bug | **Human** | none |
| Run builds and tests; paste back only failing lines | **Human** | none |
| Main code review (design, business rules, access control) | **Human** | none |
| Rename, extract, move | **IDE refactor tools** (no tokens) | none |
| Project instruction file (CLAUDE.md) | AI drafts, dev checks | `/dev-claude-md` (low) |
| Implement one named function, given the files | AI | `/dev-task` (med) |
| Narrowed code + exact error → cause and fix | AI | `/dev-ask` (low) |
| Unit tests for code just written, same session | AI | `/dev-tests` (med) |
| Diff → PR description and how to test | AI | `/dev-pr` (low) |

Never: "build feature X" or "fix until green". For repeat changes, do one by hand, then script it.

## Tester / QA

| Task | Who | Command |
|---|---|---|
| Test strategy, exploratory testing, triage, what to automate | **Human** | none |
| Acceptance criteria → test cases | AI | `/qa-cases` (low) |
| Field rules → test data | AI | `/qa-data` (low) |
| Rough notes → clear bug report with repro | AI | `/qa-bug` (low) |
| One scenario → one automation script | AI | `/qa-script` (med) |

Technical QA: all four in Claude Code. Manual QA: the first three, in the Claude app. Never: "write the full regression suite".
