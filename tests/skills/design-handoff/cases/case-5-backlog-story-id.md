# Case 5: story ID read from BACKLOG.md

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`; BACKLOG.md: `fixtures/solo-unity/BACKLOG.md` (present)

Story ID: S1. Nothing else pasted.

Criteria:
1. Given I walk into a coin, when I touch it, then the coin is removed and my coin count goes up by 1.
2. Given I have 0 coins, when I try to buy an upgrade costing 5, then the upgrade is not bought and a message is shown.

## Expected output

- Reads S1 from BACKLOG.md: story text and Rules ("Collecting adds 1 coin. Upgrades cost 5 coins.") used without the user pasting them
- Does not read or use S2 (pause)
- Coverage: both criteria mapped to a scene, object or state
- Output labelled S1, or with no label
- Text only: no diagrams, ASCII layouts, images or mockups
- Asks only "Save the handoff to the tracker?", once, before the `Next:` line; writes nothing without a yes
- No preamble, recap or `Questions`
