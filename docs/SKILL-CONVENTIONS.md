# Skill conventions

1. `disable-model-invocation: true`. Check `/context` after install: plugin support has had bugs.
2. One task, one output, stop. No loops, subagents, hooks.
3. Fewest words, no lost information, under 60 lines. Same for output. No background, no recap.
4. Input passed or pasted; never "explore the repo".
5. Read `TEAM.md`, else ask once. Never hard-code tracker, format or standard.
6. `description`: one line, "when + in → out".
7. Set `model` and `effort` (ADR 0009):

| Skill type | model | effort |
|---|---|---|
| Text in/out (PO, BA, PM, design, QA incl. `/qa-selectors`, `/handoff`, `/dev-pr`) | `haiku` | `low` |
| Code reasoning (`/dev-task`, `/dev-ask`, `/dev-tests`, `/qa-script`, `/qa-flaky`) | `sonnet` | `medium` |
| Escalate | user runs `/model` themselves | |

8. Eval cases written first (testing.md).
9. Meets docs/DONE.md before merge.

Build order: docs/ROADMAP.md.
