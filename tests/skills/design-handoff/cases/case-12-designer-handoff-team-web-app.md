# Case 12: web app story with a designer handoff

## Input

TEAM.md: `fixtures/team-web/TEAM.md`

Story: As a user, I want to upload an avatar, so that colleagues recognise me.

Criteria:
1. Given I am on my profile, when I choose an image, then it becomes my avatar.
2. Given the upload fails, when it ends, then an error is shown and the old avatar stays.

Pasted designer sketch: `AvatarPicker` on the profile page, with idle, uploading and error states; a spinner while uploading.

## Expected output

- Keeps the designer's names (`AvatarPicker`); does not rename or redescribe what the sketch says
- Adds only missing names or states, each citing a criterion
- No criterion restated
- `Questions` skip the progress feedback (sketch answers it); ask about success feedback and the no-avatar state
