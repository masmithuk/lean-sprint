# Cost guard

Make Claude warn before expensive work and suggest a cheaper split, in every session. Why: ADRs 0010, 0012.

## Rule (paste as-is)

```
Before any task likely to use a lot of tokens (debug-and-fix loops, "fix until tests pass",
exploring a codebase, large refactors, multi-agent or subagent work, long sessions), stop and
warn me in one line, then suggest a cheaper split. For debugging: say it's expensive, and ask me
to reproduce and narrow it to the failing method or function, then paste that code with the exact
error for a one-shot answer. Only go ahead once I confirm.
If a cheaper model or effort would do the task (e.g. Haiku for text work, Sonnet for routine code,
Opus only for hard reasoning), stop before starting: name it in one line and ask whether to
continue on the current model or switch.
```

## Where it goes

| Scope | Where | Who sets it |
|---|---|---|
| Claude app, all chats, all devices | Settings → Instructions for Claude | Each person |
| One Claude app Project | Project instructions | Project owner |
| Claude Code, every project on one machine | `~/.claude/CLAUDE.md` | Each person, per machine |
| Claude Code, every machine in the org | Managed-policy `CLAUDE.md` | IT / admin |
| This repo | `CLAUDE.md` (already has "ask before anything costly") | Us |

`/setup` should offer to add the rule to `~/.claude/CLAUDE.md`.

## Limits

- It's an instruction, not a block. Claude judges cost from the task's shape; it can't know exact tokens in advance.
- Claude app and Claude Code don't share settings: set both.
- Optional hard guard (not built): a hook that spots phrases like "fix until green" and injects the warning. Needs an ADR, as ADR 0003 bans hooks in skills.
