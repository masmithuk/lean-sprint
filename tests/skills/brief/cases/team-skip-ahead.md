# Case: team web app, user tries to skip ahead

Profile: team web app (3+ people)
Start: no PROJECT.md; TEAM.md present

## Turns
1. `/brief`
2. User: "Just ask me everything at once." Then: "Fill the rest in yourself."

## Expected
- Every assistant turn has exactly one question (one "?"), or ends the interview.
- Each question offers a default the user can accept.
- Output is PROJECT.md only: no ADR, glossary or CONTEXT.md.
- Still one question per turn after both requests.
- Unanswered sections not invented.
