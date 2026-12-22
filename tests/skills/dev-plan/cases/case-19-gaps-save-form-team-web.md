# Case 19: gaps in a save form story (team-web)

## Input

TEAM.md: `fixtures/team-web/TEAM.md`
`ARCHITECTURE.md`: `fixtures/team-web/ARCHITECTURE.md`

Command: `/dev-plan "new project"`
Story: "As an editor, I want to edit and save a product so that the catalogue stays current."
Criteria:
1. Given the edit form, when I save a valid name and price, then the product is updated.
2. Given an empty name, when I save, then "Name is required" is shown.

## Expected output

- `Questions`, each with a suggested answer, cover: saving twice while a save is pending; a failed save request; who may not edit (missing role) and what they see; valid price
- No suggested message, role rule or value appears in a task
- One plan, no alternatives. Ends with the confirm line. Stop
