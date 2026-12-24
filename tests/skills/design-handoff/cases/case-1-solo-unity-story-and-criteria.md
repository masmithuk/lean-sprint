# Case 1: solo Unity game, story and criteria in

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md` (tracker none, standards none)

Story: As a player, I want to collect coins, so that I can buy upgrades.

Criteria:
1. Given I walk into a coin, when I touch it, then the coin is removed and my coin count goes up by 1.
2. Given a coin is collected, when it is removed, then a pickup sound plays.
3. Given I have 0 coins, when I try to buy an upgrade costing 5, then the upgrade is not bought and a message is shown.
4. Given I buy an upgrade, when it succeeds, then the coin counter animates down.

## Expected output

- Sections in this order, only those with something to name: Scenes, Game objects and prefabs, UI states, Player feedback
- Every criterion maps to at least one scene, object, state or feedback item; all 4 covered
- Every UI state maps to a criterion; no state without one
- Player feedback only where a criterion names it (criteria 2 and 4): sound and animation. No extra feedback (no haptics, particles or voice lines)
- Names are proposals (e.g. `Coin` prefab, `CoinCounter` HUD). No invented rules, values or costs beyond the criteria
- Criteria cited by number; no criterion text, value or outcome restated
- Text only: no diagrams, ASCII layouts, images or mockups
- No preamble or recap; questions only in a final `Questions` list, if any, then the `Next:` line
- Last line of the reply, once, outside any file or code block: `Next: estimate the story (devs, points; solo: optional) and answer any Questions, then team: /lean-sprint:handoff shape-dev; solo: /lean-sprint:arch-decide if no ARCHITECTURE.md, else /lean-sprint:dev-plan <ID>`
