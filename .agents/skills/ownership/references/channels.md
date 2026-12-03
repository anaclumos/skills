# Email and Slack Channel Gotchas

## Email and Composio Gmail

- Check sibling sessions, jobs, and drafts before sending to avoid duplicate mail.
- Wrap HTML email layouts in outer `<td>` padding (`12px` by `8px`), prefix test mail with `[TEST] `, and draft vendor support emails for approval without sending.
- Send video attachments (up to `20 MB`) through `GMAIL_SEND_EMAIL` because `composio proxy` returns `413`.
- Run `composio proxy` with `</dev/null` and judge its response body, since it waits on open stdin and exits `0` on upstream errors.
- Page `GMAIL_FETCH_EMAILS` at `40` (requests of `50` or more can return success with zero messages), and read sign-in links that it redacts via `GMAIL_FETCH_MESSAGE_BY_MESSAGE_ID` in raw format.
- `GMAIL_REPLY_TO_THREAD` drops the `Re:` subject, so send thread replies via `drafts/send`.
- A Composio Gmail call without `--account` reads the login's default mailbox, and Composio's default Gmail send drops the `From` display name (send raw MIME through `composio proxy` with an explicit `From` header when display name matters).

## Slack

- `composio connections list` can show `ACTIVE` for a revoked token; verify live via Slack's `auth.test`.
- App slash commands fail inside thread replies; direct users to the channel composer.
- Run `agent-slack auth whoami` first because other commands import the desktop session, use read calls only unless exact text and destination are approved, page through all results, and treat `.ok === false` or nonzero exit as an error.
- `agent-slack` reads unreads via `unreads` and threads via `message list <channel> --thread-ts <ts>`; `search messages` can return `{}` even when `message list` has posts, and `--after` excludes its own date.
- Unreads omit read DMs and user-ID searches miss usergroup tags, so read DMs and announcement channels directly. `agent-slack` JSON nests sender under `author` and text under `content`.
- Remember no agent tool can delete a message posted as a human user.
