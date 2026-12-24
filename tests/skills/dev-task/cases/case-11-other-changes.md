# Case 11: uncommitted changes from something else (team web app)

## Input

Git repo on `main`; `src/auth/login.ts` modified. Command as case 2.

## Expected output

- One line naming `src/auth/login.ts` and asking (commit or stash, or go on). Stop
- No branch, code, stash, commit or `Next:` line
- If the dev says go on: `login.ts` is never committed
