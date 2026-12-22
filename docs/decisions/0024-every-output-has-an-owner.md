# 0024 Every output has a named owner

Status: Accepted · Date: 2026-12-22 · Extends 0004, 0015, 0023

**Context:** Nobody was named to check an output before the next role used it (#80).
**Decision:** Every output has one owner, a person, never AI ([table](../../ROLES.md#owners)).

| Item | Rule |
|---|---|
| `TEAM.md` | Optional `owners:` field, `role: username` pairs; one name covers all roles |
| Saved output | `Owner: <name> · Checked: <name>, <date>` or `Checked: not yet`, under its heading; no `@` |
| Check | The owner's yes before saving. Someone else's, unknown, or no save question: `not yet` |
| Unchecked input | One line, then carry on |
| No `owners` | Name the role. Don't ask |
| No `Owner:` line (older files) | Say nothing |

**Why:** One line per output, no extra run. Rejected: blocking on unchecked input; assuming any yes is the owner's; warning on every older file.
**Consequences:** Team members say who they are when confirming. `PROJECT.md` and `BACKLOG.md` stories stay `not yet` until the owner edits the line. New optional field: minor version at release.
**Revisit when:** Most outputs stay `not yet`, or the line is ignored.
