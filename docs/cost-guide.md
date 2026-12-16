# Cost guide

Most cost is input tokens: context re-read every turn. Output costs more per token but is far smaller. So many turns over large context is expensive; long output isn't.

General agentic-tool patterns, not measured on our sessions; measure ours via [measuring.md](measuring.md).

| Cost | Phases |
|---|---|
| High | Agentic implementation, debug loops, exploring unknown code, large refactors, multi-agent, big-diff review |
| Med | Design/spikes, tests on legacy code, refining stories into tasks |
| Low | Stories, criteria, backlog, ceremonies, commit/PR text, CI/CD (deterministic), docs from code in context |

If prices rise: least hit are deterministic tools, text work, short output, cached context. Most hit are agent loops, multi-agent runs, long sessions.

Origin: a "software factory" of agent loops used up the team's tokens fast (ADR 0001).
