# Case 5: team web app, PROJECT.md present, story ID and line

## Input

TEAM.md: `criteria style:` Given/When/Then, `standards:` WCAG 2.2 AA, `story format:` job story
PROJECT.md (present), `## Rules`: only Admin role can invite; email must be valid format; already-invited email shows an error; invite expires after 7 days; invitee gets the role chosen at invite time.

Story ID: INV-3
Story: When I am an org admin managing members, I want to invite a colleague by email, so that they can join our workspace.
Rules: none passed.

## Expected output

- Uses the 5 PROJECT.md rules; the user pastes no rules
- Asks nothing: no question, no request for rules or style
- Given/When/Then, matching TEAM.md `criteria style`; one criterion per rule: 5 criteria
- Roles named exactly (Admin, invitee); "7 days" stated exactly; error criteria say an error is shown, no wording invented
- Cites WCAG 2.2 AA only if tied to a rule; no extra a11y criteria
- Output labelled INV-3, or with no label. No preamble, recap or questions. Criteria, then a Gaps list (ID + short question) only if a rule or value is missing; no save question (pasted). Stop.
