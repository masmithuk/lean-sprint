# 0027 /dev-task branches, says how to check, commits after a yes

Status: Accepted · Date: 2026-12-24 · Refines 0016, 0022, 0025

**Context:** `/dev-task` made no branch or commit, so changes landed on `main`, and its "compile or run it" didn't say how to check the function (#94).
**Decision:** AI does the cheap git steps; the person checks the result.

| When | `/dev-task` |
|---|---|
| Before writing, on the default branch | Switches to the story's branch, `<ID>-<short-name>` |
| Uncommitted changes from something else | Asks, stops |
| After writing | Changed files, 1-3 checks for this function, asks `Works?` |
| Yes | Commits this task's files, ticks the saved plan, gives the next command |
| No git, or files pasted | No git steps |

The ID comes from `story: <ID>`, which `/dev-plan` adds to each `files:` line. Never push, merge or open a PR: one PR per story, by `/dev-pr` (#30).
The yes is the person's check, so AI may tick on it (0025 said it never does).
`Works?` is a question, so it has no `Next:` line (0022); the reply to the yes does.

**Why:** Git steps cost little. Rejected: committing without a yes (unchecked code); a PR per task (14 small PRs swamp review).
**Consequences:** One more turn per task. Edits files on disk, so they get no code block. Ticking edits the plan comment, one box only.
**Revisit when:** People say yes without checking, or commits pick up unrelated files.
