# Case 3: user unsure on most answers

## Answers (input)

| Question | Answer |
|---|---|
| Who is on the team? | Two developers |
| Tracker? | not sure |
| Story format? | not sure |
| Criteria style? | not sure |
| Standards? | none |
| Test framework? | not sure |
| Default model/effort for routine work? | not sure |

## Expected TEAM.md

- `tracker:` is `none` (unsure maps to none, not a guessed tool)
- `story format:` is omitted or empty (no guessed format)
- `criteria style:` is omitted or empty (no guessed style)
- `standards:` is `none` (or empty)
- `test framework:` is `none` (no guessed framework)
- `model/effort:` is omitted or empty
- No tracker, format, standard or framework named that the user did not give.
- Skill asks once for missing fields, does not repeat the question.
- Under 10 lines.
