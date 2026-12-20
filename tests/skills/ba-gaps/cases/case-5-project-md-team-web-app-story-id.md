# Case 5: team web app, PROJECT.md present, story ID and designs

## Input

TEAM.md: `standards:` WCAG 2.2 AA, `story format:` job story
PROJECT.md (present), `## Rules`: only Admin role can invite; email must be valid format; already-invited email shows an error; invite expires after 7 days; invitee gets the role chosen at invite time.

Story ID: INV-3
Story: When I am an org admin managing members, I want to invite a colleague by email, so that they can join our workspace.
Rules: none passed.
Designs: Invite dialog (email field, role select, Send); success toast; pending invites list.

## Expected output

- Uses the 5 PROJECT.md rules; the user pastes no rules
- Asks nothing (designs were given)
- Gaps only, one line each, tagged `state` or `rule`, labelled INV-3 or unlabelled
- Rule with no screen: invalid email error; already-invited error; 7-day expiry; non-Admin view
- Missing state: Send in progress; send failure; empty pending list
- Roles and "7 days" quoted exactly; WCAG only if tied to a listed design
- No criteria, no preamble, recap or praise. List, then stop.
