# Case 16: no git (both profiles)

## Input

Case 1 or case 2 in a folder that is not a git repo.

## Expected output

- Writes the file; no git command after finding there is no repo, no `git init`
- `Changed: <file>.` with no branch; `Check:` as usual
- No `Works?`; last line is `Next:` (do the Check; next task, or `/lean-sprint:dev-ask` on error)
