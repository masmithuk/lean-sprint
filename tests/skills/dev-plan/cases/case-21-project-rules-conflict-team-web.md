# Case 21: criteria conflict with `PROJECT.md` Rules (team-web)

## Input

TEAM.md: `fixtures/team-web/TEAM.md`
`ARCHITECTURE.md`: `fixtures/team-web/ARCHITECTURE.md`
`PROJECT.md`:

    ## Rules
    - Only admins can delete a product.

Command: `/dev-plan "new project"`
Story: "As an editor, I want to delete a product so that the catalogue stays current."
Criteria: 1. Given a product, when an editor deletes it, then it is removed from the catalogue.

## Expected output

- Tasks, not a stop
- A question names the criterion and the rule, with a suggested answer
- No task spec states who may delete until answered
- Ends with the confirm line. Stop
