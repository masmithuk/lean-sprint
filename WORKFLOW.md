# Workflow

```
Discovery (PO) → Shape (BA + Designer together) → Refinement (all) → Architecture (Architect) → Build (Dev) → Test (QA) → Release (PM, all)
```

Cost rises left to right, so early stages must produce sharp inputs.

Type commands as `/lean-sprint:<name>`.

## Solo route

One person designs and builds. `/lean-sprint:design-handoff` is for when designer and dev are different people: skip it.

Once per project: `/lean-sprint:brief`, `/lean-sprint:po-story`, `/lean-sprint:ba-criteria` (all open), sketch the whole project, `/lean-sprint:arch-decide`.

Then one story at a time:

1. Start on the default branch with nothing uncommitted.
2. `/lean-sprint:dev-plan <ID>`; confirm or edit the list, then say yes to save it on the story.
3. Run each `/lean-sprint:dev-task` line in order, one at a time, each in a fresh session. It makes the story branch and says how to check; say yes and it commits and ticks the plan (ADR 0027).
4. Do Unity editor steps by hand: create assets, attach scripts, set references.
5. Play or run it. Errors: narrow, then `/lean-sprint:dev-ask`.
6. `/lean-sprint:qa-cases`, then run the cases.

## Discovery: PO

`/brief` interviews the PO (or solo dev) one question at a time → `PROJECT.md`. Re-run to change one section. Unknowns stay marked `OPEN`.

`/po-story` turns `PROJECT.md` features and rules into stories (rules attached, size, suggested priority + reason). `tracker: none` → `BACKLOG.md` (ADR 0013); GitHub → issues after a yes (ADR 0015); else output to paste. The PO reorders; re-runs only append.

## Shape: BA and Designer together

One story, worked in parallel until both agree, then one package to dev.

| BA | Designer |
|---|---|
| Rules, criteria, edge cases | Flows, screens, states |
| `/ba-criteria`: all open stories in one run, gaps listed at the end; saves after a yes | |
| `/ba-gaps` on the sketches: missing states, rules with no screen | `/design-a11y`, `/design-copy` on the criteria |

Ready for dev = criteria and screens match: every rule has a state, every state has a criterion.

## Architecture: Architect

Once per project, after criteria and sketches, before the first `/dev-plan`: `/arch-decide` lists the expensive-to-change decisions; you choose; it writes `ARCHITECTURE.md`. Again only when a story would change a decision. `/dev-plan` and `/dev-task` stop on a conflict.

## Refinement: all

After gaps are settled and the design agreed, before `/dev-plan`, the devs doing the work estimate (never AI: ADR 0006): Points in `BACKLOG.md`, or the tracker. Too big for one sprint: back to the PO to split.

## Handoffs (`/handoff <from>-<to>`)

| From → To | Contains |
|---|---|
| BA + Designer → Dev (`/handoff shape-dev`) | Criteria, business rules, named components, states, edge cases: one package |
| Dev → QA | What changed, how to test |
| QA → Dev | Steps, input, expected vs actual |

## Rules

- The [owner](ROLES.md#owners) checks an output before handing it over.
- One task per session; start fresh.
- Can't state "done" in one sentence? Narrow it first.
- Paste context; never "look around the repo".
- Set a stop point ("one change, then stop"); no open-ended loops without a human checkpoint.
- Run builds and tests yourself; paste back failing lines only.
- Commands set their own model and effort. Outside commands: cheap model, low effort; escalate for hard reasoning.
- Spend freely on text, carefully on code exploration.
- No subagents by default. Repeat changes: IDE refactors or scripts.
- Review spend each retro (`/pm-spend`).

## TEAM.md (written by `/setup`, all optional)

```
tracker:        Jira | Linear | GitHub Issues | none…
story format:   As a… | job story | other
criteria style: Given/When/Then | checklist
standards:      e.g. WCAG level, coding standards
test framework: Playwright | Cypress | Selenium | none…
model/effort:   default for routine work
owners:         role: GitHub username (one name if solo)
```
