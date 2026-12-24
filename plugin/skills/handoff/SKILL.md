---
description: When work passes between roles: work item and handoff type in, handoff note out.
disable-model-invocation: true
model: haiku
effort: low
---
Input: the work item (story, change or bug) pasted, and the handoff type: shape-dev, dev-qa or qa-dev. If the type is missing or not one of these, ask once.
Cap (estimate of ~200k tokens a run): 1 work item, 500 lines. One pass, no loops. Over it, or asked to debug, search code or watch builds: one line (what to do, why: too costly for AI, what to paste back), then stop.

Read TEAM.md, else ask once for any field the note needs. Never assume a tracker or standard.

Output one note with these sections.

shape-dev (BA + Designer to Dev):
- Criteria: Given/When/Then, or checklist per TEAM.md criteria style.
- Business rules.
- Named components.
- States.
- Edge cases.
- Standards from TEAM.md, if set (e.g. WCAG level, focus and error rules).

dev-qa (Dev to QA):
- What changed.
- How to test.
- Expected result.
- Build, scene or page, and environment.
- Known gaps.

qa-dev (QA to Dev):
- Steps, numbered.
- Input.
- Build, browser and commit.
- Expected vs actual.
- Scope.

Rules:
- Copy facts as given. Add no fields.
- qa-dev: one bug per note.
- No recap of the story.
- shape-dev only: every rule has a state; every state has a criterion.

Output: the note and its `Next:` line only. Stop.

End a finished reply (not asking, refusing or handing over) with the one line for its type, last, never in a file, comment or code block; don't run it:
- shape-dev:
  `Next: give dev the note to check, then /lean-sprint:arch-decide if no ARCHITECTURE.md, else /lean-sprint:dev-plan <ID>`
- dev-qa:
  `Next: give QA the note, then /lean-sprint:qa-cases with the acceptance criteria`
- qa-dev:
  `Next: dev narrows it to one function, then /lean-sprint:dev-ask with that function and the exact error`
