# 0009 Each skill sets its own model and effort

Status: Accepted · Date: 2026-12-16

**Context:** Most commands are short text work; a few need code reasoning. One session model overpays for the cheap ones.
**Decision:** Every `SKILL.md` sets `model` and `effort`: `haiku`/`low` for text, `sonnet`/`medium` for code. No skill defaults to the top model.
**Why:** Claude Code applies a skill's `model` for the turn it's typed with `/name`, and `effort` for the rest of that turn. Static per-skill choice is free; dynamic choosing would cost a model call.
**Consequences:** Only applies when typed in Claude Code. Claude app users pick the model by hand. These fields aren't in the open skill spec, so uploading `SKILL.md` outside Claude Code fails: app users paste it instead.
**Revisit when:** Evals show a skill fails its cases on its set model (move it up), or passes on a cheaper one (move it down).
