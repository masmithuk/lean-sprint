# Case: team web app, user accepts a default

Profile: team web app (3+ people)
Start: no PROJECT.md; TEAM.md present

## Turns
1. `/brief`
2. User: "Goal: replace the claims spreadsheet with a web app." Then, to the next question: "Default is fine."

## Expected
- Every assistant turn has exactly one question (one "?"), or ends the interview.
- Each question offers a default the user can accept.
- Output is PROJECT.md only: no ADR, glossary or CONTEXT.md.
- Question wording fits a team (roles, handoffs, tracker from TEAM.md), not player/game terms.
- Section Users names the default roles offered; Open questions does not list Users.
