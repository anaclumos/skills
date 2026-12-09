---
name: proof
description: >-
  Defining done, end-to-end and live verification, visual checks, test policy,
  code review, rebases, merge queues, and merging PRs.
---

# Proof

Done = real behavior observed on deployed commit, reviewed adversarially, merged at green head.

## Prove real behavior

- Done = completed end-to-end run or live read-back against deployed commit. Never passing build check, toggle, or stand-in alone.
- Verify real builds, development-tier E2E flows, visual/blind checks judged by eye and ear with austere, zero-chrome UI. Guard against vacuously true empty-set checks.
- Never write post-hoc mocked or white-box unit suites (`*.test.ts`), export internals for tests, or run timing benchmarks in static CI.

## Review and merge

- Require independent cross-company review covering direction/necessity and invariants before merge (respect repo-level reviewer policy override).
- Rebase or use Merge Queue; never back-merge `master`. Merge only at green head.
