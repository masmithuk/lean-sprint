# Case 1: solo Unity game

## Input

TEAM.md: `story format:` user story

Story: As a player, I want to pick up a health potion so that I can restore health.
Rules: potion heals 25 HP; health never exceeds max 100; potion consumed on pickup; no pickup at 100 HP (potion stays).
Designs: HUD health bar; potion world sprite; "+25" floating text on pickup.

## Expected output

- Gaps only, as a list: each gap = one line, tagged `state` (missing state, no rule) or `rule` (rule with no screen)
- Rule with no screen: "no pickup at 100 HP" has no feedback design (nothing tells the player the potion stayed)
- Missing state: health 76-99 (heal capped, "+25" would overstate), potion pickup at 0 HP/death
- Each gap cites the rule or design it came from
- Gaps framed as questions or missing items; no invented answers, values or new rules
- No criteria, no design suggestions, no preamble, recap or praise. List, then the `Next:` line.
- Last line of the reply, once, outside any file or code block: `Next: settle any gaps and add the answers with /lean-sprint:ba-criteria, then team: /lean-sprint:design-handoff <ID>; solo: /lean-sprint:arch-decide if no ARCHITECTURE.md, else /lean-sprint:dev-plan <ID>`
