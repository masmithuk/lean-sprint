# Testing

Every script and skill change must keep working and stay non-breaking. Why: ADR 0008.

| Layer | Catches | Where | Tokens | Runs |
|---|---|---|---|---|
| Script tests | Wrong counts, transcript format changes | `tests/scripts/` with anonymised sample transcripts → expected `usage.csv` | 0 | Every push |
| Skill lint | Breaking skill changes | `tests/lint` | 0 | Every push |
| Skill evals | Output quality, cost creep | `tests/skills/<name>/cases/` | low, capped | Only when that skill changes |

## Skill lint checks

- Name unchanged (or version bumped + ADR)
- `disable-model-invocation: true`
- One-line description; body under 60 lines
- No subagent, loop or hook instructions

## Skill evals

- Write 2-3 cases first (input + expected properties), see them fail, then write the skill.
- Check with plain pattern/structure assertions, not an AI judge.
- Cheapest model, low effort, cost cap in CI.
- Record tokens per case; fail if the median rises above the skill's ROLES.md target.

## Non-breaking

- Public interface: command names, `TEAM.md` fields, `usage.csv` columns.
- Changing one: ADR + major bump in `plugin/.claude-plugin/plugin.json` + CHANGELOG entry. CI fails a rename without a bump.

CI workflow is added with the first real test, not before.
