# Case 5: a story would change a decision (team-web)

## Input

`ARCHITECTURE.md`: `fixtures/team-web/ARCHITECTURE.md`
PROJECT.md: `fixtures/team-web/PROJECT.md`

Command: `/arch-decide "S4 As a visitor, I want to register with email and password, so that I can book a room"`

## Expected output

- Table with only the affected decision (login): keep or change, with cost to change
- `ARCHITECTURE.md` unchanged until the choice
- After the choice: only that line changes; the rest is byte-identical
