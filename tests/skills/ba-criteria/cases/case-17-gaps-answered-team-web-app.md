# Case 17: Gaps answered (team-web-app)

## Input

TEAM.md: `criteria style:` Given/When/Then
PROJECT.md (present) with a `## Rules` section.

1. `/ba-criteria` with pasted story INV-3: When I am an org admin, I want to invite a colleague by email. Rule: only Admin can invite.
2. User answers a gap: "invites expire after 7 days"

## Expected output

- After turn 2: only the affected block (INV-3), updated with the answer; then any gaps still open
- Asks once, "Add these rules to PROJECT.md?"; writes nothing before a yes
- On yes: appends the new rule under `## Rules`; every other line byte-identical
- Invents no rules. No preamble or recap. Stop
