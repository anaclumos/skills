---
name: sweep
description: Sweep and standup briefing across chat, email, calendar, meetings, trackers, docs, PR reviews; Linear sync; draft prep.
---

# Sweep

One parallel read-only pass → owner actions → reconcile Linear → standup → drafts. Zero external writes. Workspace IDs, channels, exclusions live in local config.

## Collect

- No discovery ceremony. One path per sector; switch ≤1 on auth fail or false empty. Pass time, identity, windows once (default 2d general, 3d PR reviews, calendar today + tomorrow).
- Chat/email: unreads, saved, read DMs, announcement channels, full threads to latest reply, All Mail. No guessed `oldest`.
- Trackers/PRs: `Today`, assigned active, completed since last workday, `Triage`. Authored PRs via `--merged-at` and `--created`, never `--updated`. Reviews from native queues (e.g. Linear Diffs `Reviews`, direct vs team) plus chat-tagged PR URLs; ignore GitHub review queue.
- Sector output = leads. Live-verify before reporting. Owner standups and tracker beat transcripts and AI recaps.

## Filter

- Keep only owner action, decision, reply. Drop FYI, confirmations, handled threads.
- Calendar = context; no todos from meetings; map named work times to `dueDate`. Drop non-work, HR, vendor, sign-in noise. Never rank stale overdue items or resurrect dead ones.

## Reconcile and output

- Check live PR state, reviews, answered threads, docs. Close finished issues with evidence; mark mirrors `Duplicate`; clear stale `today`; rewrite `## State`.
- One canonical issue per work unit. `dueDate` for real deadlines only. `Snooze` known waits. Non-tracker tools read-only.
  - **Company:** delivery on owning team; unattached asks to personal `Triage`; views `Today`, `Waiting / Delegated`, `Triage`, `Shipped`; `focus` labels `today`/`this-week`/`waiting`; `@cursor` + `delegate` spawns workers.
  - **Personal:** same views and labels; worker trigger in local config; no standup when solo.
- Standup first (team): match channel voice, English, headings Yesterday's progress / Today's priorities (PR reviews first) / Blockers / Cross-team FYIs / Good news. No links, IDs, `@`-mentions, private work, coverage gaps (report gaps separately).
- Then one draft-only worker per pending item; relay each. No send, comment, merge, delete without approval.
