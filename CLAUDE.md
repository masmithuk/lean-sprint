# lean-sprint

Claude Code plugin: short, manual, role-based skills that keep token spend low. Humans do context-heavy work; AI does bounded tasks.

Status: docs and scaffold. No skills or scripts built yet.

## Rules for any session here

- Fewest words, no lost information. Applies to docs, skills, ADRs, output. Prefer tables and one-liners.
- Ask before anything costly (big reads, many files, rewrites). Propose in one line.
- Read only the doc your task needs (index below). Don't scan the repo.
- Skills: follow docs/SKILL-CONVENTIONS.md. No subagents, hooks or loops.
- Done = docs/DONE.md: documented in the KB and measured. No exceptions.
- Tests first: write eval cases or script tests before the code (docs/testing.md).
- Design change? Add an ADR in docs/decisions/. Never edit an accepted one.
- Command names and TEAM.md fields are public: renames need an ADR + major version.

## Index: read this when…

| Task | Read |
|---|---|
| What each role does, human vs AI | ROLES.md |
| Flow, handoffs, team rules, TEAM.md | WORKFLOW.md |
| Writing or editing a skill | docs/SKILL-CONVENTIONS.md, docs/testing.md |
| Writing or editing a script | docs/testing.md, docs/measuring.md |
| Why a choice was made | docs/decisions/ (titles say it) |
| What to build next | docs/ROADMAP.md |
| Cost background | docs/cost-guide.md |
| Warn-before-expensive rule | docs/cost-guard.md |
| Linked third-party skills | README.md |
| Model per command | docs/SKILL-CONVENTIONS.md |
| Is it finished? | docs/DONE.md |
| What each command costs | docs/costs.md |
