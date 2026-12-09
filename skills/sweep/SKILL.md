---
name: sweep
description: >-
  Full sweep and standup briefing across chat, email, calendar, meeting notes,
  trackers, docs, and PR reviews, plus Linear sync and draft prep.
---

# Sweep

Read live signals across tools in one parallel read-only pass, filter to owner action, reconcile stale Linear state against outside truth, ship team standup first (if team workspace), prep drafts with zero external writes. Keep workspace IDs, channels, excluded repos, dead-item lists in local config.

## Collect & verify

- Parallel read-only pass across chat, email, meetings, calendar, trackers, docs, PR reviews. Skip discovery ceremony (`--help` loops, catalog tours, rule globs). One path per sector; switch <=1 time on auth fail or false empty. Pass current time, identity, windows once (default: 2d general, 3d PR reviews, rest of today + tomorrow calendar).
- Read where defaults hide signal:
  - **Chat & email:** unreads, saved items, already-read DMs, announcement channels, full threads to latest reply (later reply can withdraw ask), All Mail (not just inbox). Omit guessed `oldest` timestamps.
  - **Trackers & PRs:** `Today` view, active assigned issues, completed since last working day, `Triage`. Authored PRs via `--merged-at` and `--created` (never `--updated`). PR reviews from native review queues (e.g. Linear Diffs `Reviews`, split direct asks vs team-wide noise) + explicit chat-tagged PR URLs; ignore raw GitHub review queues.
- Sector outputs = leads only. Live-verify unanswered DMs, kept PR reviews, due-today items, shipped work. Trust owner standups + tracker over unlabeled transcripts or AI recaps; report mismatch as fact about recap.

## Filter to action

- Keep only owner action, decision, or reply. Drop FYI chatter, confirmations, handled threads.
- Calendar = context only (no todos from meetings or "post standup"; map named work times to issue `dueDate`). Drop non-work/HR/vendor/sign-in/tool housekeeping. Never rank overdue `dueDate` without fresh signal. Never resurrect dead or postponed items.

## Reconcile Linear, standup & drafts

- **Reconcile stale Linear items against real outside signals:** never trust stale tracker state blindly. Check live PR state (merged/closed), submitted GitHub reviews, answered chat/email threads, and updated docs — close finished issues with evidence, mark mirror tickets `Duplicate` of canonical issue, clear stale `today` labels, and rewrite `## State` in place.
- **Adapt to personal vs company Linear workspace:** one canonical issue per unit of work; never spawn daily `"Now"`, `"Draft"`, PR-review, or mirror wrapper tickets.
  - **Company workspace:** keep shared delivery canonical on owning team (cross-link via relations), land unattached asks in personal-team `Triage`, use cross-team personal views (`Today`, `Waiting / Delegated`, `Triage`, `Shipped`) + single-select `focus` labels (`today`, `this-week`, `waiting`), mention `@cursor` (with `delegate`) directly on canonical issue to spawn workers.
  - **Personal workspace:** same views, `focus` labels, `Triage`, `Snooze`, attachments, automations across personal teams/projects; mention `@capy` directly on Linear issue to spawn workers; skip team standup when solo.
  - **Both:** `dueDate` for real external deadlines only; `Snooze` waiting items with known check-in date instead of parking in `In Review`; prefer native tracker automations over polling; keep all non-tracker tools read-only.
- **Standup first (team workspace):** deliver copy-paste standup before drafts — match recent channel voice, English unless told otherwise, default 5 headings (Yesterday's progress, Today's priorities with PR reviews first, Blockers/help needed, Cross-team dependencies/FYIs, Good news if any), plain team language (no links, bare IDs, `@`-mentions, private/excluded work, or sweep coverage gaps — report gaps separately).
- **Per-task drafts:** after standup/briefing, spawn 1 draft-only worker per pending item against canonical issue, relay each as it finishes. Zero send/comment/merge/delete/external mutation without explicit approval.
