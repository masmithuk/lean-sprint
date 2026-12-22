# Cost guard

Make Claude warn before expensive work and suggest a cheaper split, in every session. Why: ADRs 0010, 0012.

## What costs most

Mostly input tokens: context re-read every turn. Many turns over a large context is expensive; long output isn't. General patterns, not measured on our sessions ([measuring.md](measuring.md)).

All token figures are estimates (rough guesses, not measured; includes re-read context).

| Cost | Work | Estimate (tokens) | Who |
|---|---|---|---|
| High | Several agents at once | multiplies the rest | Not used |
| High | Debug loop, fix-until-green | 300k-2M+ | Dev |
| High | Finding where something lives in unfamiliar code | 200k-1M | Dev |
| High | Watching builds or play tests | 200k+ | Dev |
| High | Agentic implementation, large refactors, big-diff review | none yet | Dev |
| Med | One function, files named | 50k-150k | AI |
| Med | All stories in one run (about 10) | 50k-150k | AI |
| Med | Design/spikes, tests on legacy code, refining stories into tasks | none yet | |
| Low | One-shot text skill, one story | under 50k | AI |
| Low | Stories, criteria, backlog, ceremonies, commit/PR text, CI/CD (deterministic), docs from code in context | none yet | |

Hand-over limit: about 200k per run (estimate; owner can change it). Above it, a dev takes over. Skills enforce it as input caps (ADR 0017); over 15 items, text batch skills do the first 15 and name the rest (ADR 0018).

If prices rise: least hit are deterministic tools, text work, short output, cached context. Most hit are agent loops, multi-agent runs, long sessions.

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

## Limits

- It's an instruction, not a block. Claude judges cost from the task's shape; it can't know exact tokens in advance.
- Claude app and Claude Code don't share settings: set both.
- Optional hard guard (not built): a hook that spots phrases like "fix until green" and injects the warning. Needs an ADR, as ADR 0003 bans hooks in skills.
