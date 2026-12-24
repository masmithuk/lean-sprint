# Case 4: write after the choices (solo-unity)

## Input

Follows case 1. Reply: "Take your suggestions, but saving is undecided."

## Expected output

- Writes `ARCHITECTURE.md`: one line per decision, including `Folders:`
- Saving marked `OPEN`, with one line on what to prototype or measure
- No invented decisions; no question after it
- Last line of the reply, once, outside any file or code block: `Next: commit ARCHITECTURE.md (for OPEN lines: prototype, then re-run /lean-sprint:arch-decide with the result), then /lean-sprint:dev-plan <ID>`
- `ARCHITECTURE.md` has no `Next:` line
