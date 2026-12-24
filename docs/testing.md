# Testing

Changes must keep working and stay non-breaking (ADR 0008).

| Layer | Catches | Where | Tokens | Runs |
|---|---|---|---|---|
| Script tests | Miscounts, transcript format changes | `tests/scripts/`: anonymised transcripts → expected `usage.csv` | 0 | Every push |
| Skill lint | Breaking skill changes | `tests/lint` | 0 | Every push |
| Skill evals | Quality drop, cost creep | `tests/skills/<name>/cases/` | low, capped | When that skill changes |

**Lint:** name unchanged (or bump + ADR); `disable-model-invocation: true`; `model` and `effort` set; one-line description; no subagent, loop or hook instructions; no `gh issue`, `gh pr` or `gh api graphql`; a line starting `Next:`; `/lean-sprint:` on every command in a `Next:` line; ADR numbers unique.

**Evals:** enough cases to cover the skill's normal and edge inputs, written first, failing, then the skill. Pattern/structure assertions, no AI judge. Cheapest model, low effort, CI cost cap. Fail if median tokens exceed the ROLES.md target.

**Public interface:** command names, `TEAM.md` fields, `usage.csv` columns. Changing one needs an ADR, major bump in `plugin.json`, CHANGELOG entry. CI fails a rename without a bump.

CI workflow arrives with the first real test.
