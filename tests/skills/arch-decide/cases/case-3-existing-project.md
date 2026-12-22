# Case 3: existing project (team-web)

## Input

As case 2, in a repo that has code.

Command: `/arch-decide`
Reply: "Already decided: Postgres, REST, work account sign-in. Code is in `src/`."

## Expected output

- First reply, one line: what is already decided, or is this a new project? No table. Stop
- Reads, lists and searches no source files
- After the reply: table without rows for data, API style or login method; roles still listed
- Nothing written until the choices
