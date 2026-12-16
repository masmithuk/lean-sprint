# Definition of done

A command or script isn't done until every box is ticked. The PR lists them.

| Check | Where |
|---|---|
| Eval cases or tests written first, passing | `tests/` |
| Lint passes (incl. `model`, `effort`) | CI |
| Row in ROLES.md: task, who, command, cost target | ROLES.md |
| Why it exists, if a design choice: ADR | docs/decisions/ |
| Measured: median tokens and est. cost from evals and real runs | docs/costs.md |
| CHANGELOG entry; version bump if public interface changed | CHANGELOG.md, plugin.json |

`docs/costs.md` is generated, never hand-edited: `scripts/usage --report > docs/costs.md`. Regenerate each sprint and on every skill change.
