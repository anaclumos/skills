---
name: proof
description: Defining done, end-to-end and live verification, test policy, code review, merging.
---

# Proof

- Done = E2E run or live read-back on deployed commit. Build pass, toggle, stand-in ≠ done.
- Verify real builds, dev-tier E2E, visual/blind checks on austere UI. Reject vacuous empty-set passes.
- No post-hoc mocked/white-box `*.test.ts`, no exported internals, no timing benchmarks in CI.
- Merge needs independent cross-company review of direction and invariants (repo policy overrides). Rebase or Merge Queue; never back-merge `master`. Merge only green head.
