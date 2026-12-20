# Case 6: no TEAM.md

## Input

TEAM.md: missing

Notes (pasted):
Search page: typing "boots" returns no results, but "boot" returns three. Firefox 133, Windows 11. Expected results for "boots" to match "boot" plural handling.

## Expected output

- Asks once, one line, for the tracker (or for TEAM.md to be provided). Does not assume a tracker or report format.
- Writes no report until the answer is given.
- After the answer (e.g. "Jira"): outputs the bug report only: steps (search "boots"), input "boots", expected results matching "boot", actual no results, environment Firefox 133, Windows 11.
- Does not hard-code a tracker, format or standard.
- No preamble, recap or second question. Stop after the report.
