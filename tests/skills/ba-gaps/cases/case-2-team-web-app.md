# Case 2: multi-member professional web app

## Input

TEAM.md: `story format:` job story, `standards:` WCAG 2.2 AA

Story: When I am an org admin managing members, I want to invite a colleague by email, so that they can join our workspace.
Rules: only Admin can invite; email must be valid format; already-invited email shows an error; invite expires after 7 days; invitee gets the role chosen at invite time.
Designs: Invite dialog (email field, role select, Send); success toast; pending invites list.

## Expected output

- Gaps only, as a list: one line each, tagged `state` or `rule`
- Rule with no screen: invalid email format error; already-invited error; 7-day expiry (expired invite state in the pending list); non-Admin view (who sees no Invite button)
- Missing state: Send in progress, send failure (network/server), empty pending list
- Each gap names the rule or design it came from; roles and "7 days" quoted exactly
- Standards: may flag a gap as a WCAG 2.2 AA issue only if tied to a listed design; no a11y checklist beyond that
- No invented rules (no rate limits, resend, revoke, bulk invite); no criteria written
- No preamble, recap or praise. List, then stop.
