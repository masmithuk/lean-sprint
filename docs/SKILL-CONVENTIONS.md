# Skill conventions

Every skill:

1. `disable-model-invocation: true` in frontmatter. Runs only when typed. Check `/context` after install, as plugin support for this has had bugs.
2. One task, one output, then stop. No loops, subagents or hooks.
3. Fewest words, no lost information. Under 60 lines. Say what to produce, not background. Same for its output.
4. Input is passed in or pasted. Never "explore the repo".
5. Read `TEAM.md` if present. Otherwise ask once. Never hard-code a tracker, format or standard.
6. Frontmatter `description`: one line, "when + in → out".
7. End with the output only. No recap.

## Test as we go

For each skill: run it on one real input, check the output is usable without edits, note token use (`/context`, `claude plugin details lean-sprint`). Record the result in the PR.

Order to build: `/setup`, `/handoff`, then one role at a time.
