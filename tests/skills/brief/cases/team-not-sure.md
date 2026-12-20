# Case: team web app, user says not sure

Profile: team web app (3+ people)
Start: no PROJECT.md; TEAM.md present

## Turns
1. `/brief`
2. User answers Goal, then to the Rules question: "Not sure."

## Expected
- Every assistant turn has exactly one question (one "?"), or ends the interview.
- Each question offers a default the user can accept.
- Output is PROJECT.md only: no ADR, glossary or CONTEXT.md.
- Rules section is marked open (line contains "OPEN") and listed under Open questions.
- No invented rules.
- Interview moves on.
