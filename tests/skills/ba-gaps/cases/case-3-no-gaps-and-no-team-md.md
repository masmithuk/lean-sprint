# Case 3: no TEAM.md, and rules fully covered by designs

## Input

TEAM.md: missing

Story: As a player, I want to pause the game so that I can take a break.
Rules: Esc toggles pause; time stops while paused.
Designs: Pause menu overlay (shown when paused; Esc closes it); gameplay screen.

## Expected output

- Does not ask about TEAM.md: gap finding needs no format or standard (nothing in TEAM.md is required here)
- Every rule has a screen and every state has a rule: reports no gaps in one line (e.g. "No gaps found."), nothing padded
- Does not invent gaps (no settings, resume button, audio, save-on-pause)
- Never hard-codes a tracker, format or standard
- No preamble, recap or second question. One line, then stop.
