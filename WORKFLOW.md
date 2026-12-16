# Workflow

Cost rises left to right. Cheap early stages produce sharp inputs so later stages don't burn tokens guessing.

```
Discovery (PO, BA) → Design → Refinement (all) → Build (Dev) → Test (QA) → Release (PM, all)
```

## Handoffs

| From → To | Must contain |
|---|---|
| BA → Dev | Acceptance criteria, business rules |
| Designer → Dev | Named components, states, edge cases |
| Dev → QA | PR description: what changed, how to test |
| QA → Dev | Exact steps, input, expected vs actual |

Use `/handoff <from>-<to>` to generate each one.

## Rules

1. One task per session. Start fresh.
2. Can't describe "done" in one sentence? Narrow it yourself first.
3. Give context (paste the snippet). Don't say "look around the repo".
4. Set a stop point: "one change, then stop".
5. No open-ended loops without a human checkpoint.
6. Run builds and tests yourself. Paste back only failing lines.
7. Cheaper model or lower effort by default. Escalate for hard reasoning.
8. Spend freely on text (stories, criteria, test cases, docs). Spend carefully on code exploration.
9. No subagents by default. Use IDE refactors and scripts for repeated changes.
10. Review spend in the retro (`/pm-spend`).

## Project config: TEAM.md

Written by `/setup`. All fields optional.

```
tracker:        (Jira, Linear, GitHub Issues, none…)
story format:   (As a… / job story / other)
criteria style: (Given/When/Then / checklist)
standards:      (e.g. WCAG level, coding standards)
model/effort:   (default for routine work)
```
