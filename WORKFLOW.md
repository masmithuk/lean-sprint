# Workflow

```
Discovery (PO, BA) → Design → Refinement (all) → Build (Dev) → Test (QA) → Release (PM, all)
```

Cost rises left to right, so early stages must produce sharp inputs.

## Handoffs (`/handoff <from>-<to>`)

| From → To | Contains |
|---|---|
| BA → Dev | Acceptance criteria, business rules |
| Designer → Dev | Named components, states, edge cases |
| Dev → QA | What changed, how to test |
| QA → Dev | Steps, input, expected vs actual |

## Rules

1. One task per session; start fresh.
2. Can't state "done" in one sentence? Narrow it first.
3. Paste context; never "look around the repo".
4. Set a stop point: "one change, then stop".
5. No open-ended loops without a human checkpoint.
6. Run builds and tests yourself; paste back failing lines only.
7. Commands set their own model and effort. Outside commands: cheap model, low effort; escalate for hard reasoning.
8. Spend freely on text, carefully on code exploration.
9. No subagents by default. Repeat changes: IDE refactors or scripts.
10. Review spend each retro (`/pm-spend`).

## TEAM.md (written by `/setup`, all optional)

```
tracker:        Jira | Linear | GitHub Issues | none…
story format:   As a… | job story | other
criteria style: Given/When/Then | checklist
standards:      e.g. WCAG level, coding standards
test framework: Playwright | Cypress | Selenium | none…
model/effort:   default for routine work
```
