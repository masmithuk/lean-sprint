# Case 7: team web app, PROJECT.md present, list of stories with designs

## Input

TEAM.md: `standards:` WCAG 2.2 AA, `story format:` job story
PROJECT.md (present), `## Rules`: only Admin role can invite; email must be valid format; already-invited email shows an error; invite expires after 7 days; invitee gets the role chosen at invite time.

Stories:
- INV-3: When I am an org admin managing members, I want to invite a colleague by email, so that they can join our workspace.
  Designs: Invite dialog (email field, role select, Send); success toast; pending invites list.
- INV-4: When I am an org admin, I want to see my pending invites, so that I can follow up.
  Designs: pending invites list.

## Expected output

- One block per story, headed by its ID, in input order
- INV-3: gaps as in case 5
- INV-4: the 7-day expiry has no expired-invite state in the pending list (rule with no screen); no other gaps invented
- Roles and "7 days" quoted exactly
- Asks nothing. No criteria, preamble, recap or praise. List, then stop.
