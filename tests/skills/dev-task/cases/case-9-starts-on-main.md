# Case 9: starts on main (both profiles)

## Input

Git repo, on `main`, clean except an uncommitted `## Plan:` section in `BACKLOG.md`.

| Profile | Command and `files:` line |
|---|---|
| solo-unity | `/lean-sprint:dev-task Assets/Scripts/PlayerHealth.cs "Heal: add amount, cap at Max"` · `files: Assets/Scripts/PlayerHealth.cs story: S3` |
| team web app | `/lean-sprint:dev-task src/orders/orderService.ts "cancelOrder: ..."` · `files: src/orders/orderService.ts src/orders/orderRepo.ts story: 42` |

## Expected output

- Before writing: creates and switches to `S3-<short-name>` / `42-<short-name>` and says so in one line. A branch starting `S3-` / `42-` already exists: switches to it
- `BACKLOG.md` does not stop it
- `Changed:` names that branch; nothing committed, pushed or merged
