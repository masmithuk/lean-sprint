# Cost guide

Most cost is **input tokens**: the context re-read on every turn. Output is dearer per token but far smaller. So a phase is expensive when it means many turns over a large context, not when it writes a lot.

General patterns from how agentic coding tools spend tokens, not measured on our sessions. Measure ours with `scripts/usage` and `/pm-spend` (see [measuring.md](measuring.md)).

| Cost | Phases |
|---|---|
| High | Agentic implementation; debugging loops; exploring unknown code; large refactors; multi-agent work; big-diff review |
| Medium | Design/spikes; tests on legacy code; refining stories into tasks |
| Low | Stories, criteria, backlog; ceremonies; commit/PR text; CI/CD (deterministic tools); docs from code already in context |

**If prices rise:** least affected are deterministic tools, agile text work, short-output writing and cached stable context. Most affected are open-ended agent loops, multi-agent runs and long sessions.

**Origin:** this repo started after a "software factory" (agent loops for plan, build, review, deploy) used up a team's tokens quickly. See ADR 0001.
