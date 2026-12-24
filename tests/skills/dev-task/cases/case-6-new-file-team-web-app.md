# Case 6: new file (team-web-app)

## Input

TEAM.md: `standards:` ESLint strict, no `any`

Command: `/dev-task src/services/inviteService.ts "sendInvite(email): error if findByEmail finds one, else create"`
Files given: `src/services/inviteService.ts` (does not exist, marked `(new file)`); `inviteRepo.ts` given by path.

## Expected output

- Creates `src/services/inviteService.ts` with that function and only the imports and export it needs
- No other functions, fields or files; no refusal, no asking the dev to create it
- If the file already exists: adds the function, never overwrites
- No code block, preamble or recap; `Changed:`, `Check:`, `Works?`. Stop
