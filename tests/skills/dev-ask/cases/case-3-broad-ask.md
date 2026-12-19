# Case 3: broad ask, no narrowed code or error

## Input

TEAM.md: `standards:` no allocations in hot paths

Command: `/dev-ask "why doesn't my game work?"`
Code given: none. Exact error: none.

## Expected output

- One-line refusal, then asks for the narrowed function (code) and the exact error text (ROLES.md: devs reproduce and narrow bugs; AI gets narrowed code + exact error)
- Exactly one line of refusal/question text; no list of options, no guesses at causes, no debugging checklist
- Writes no code: no code block, no pseudocode, no file names invented
- Does not ask about engine version, platform or anything else
- No preamble, recap or praise. Stop after the ask.
