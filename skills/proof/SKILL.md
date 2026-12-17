---
name: proof
description: Defining done, test policy, end-to-end verification, rewrites, UI and document review, code review, merging.
---

# Proof

- First check whether the available data can tell right from wrong. If it only measures a proxy, name the missing evidence before claiming success.
- Before rewriting, capture behavior people rely on. Replay the same cases after. Fix bugs separately.
- Prove one real case end to end. For rollouts, test one representative group in full before expanding. Include known failures. Reject empty passes.
- Check raw results against the source. Reconcile totals. State what remains unverified.
- Start cold. Try the main action at real screen sizes. Read docs as the person making the decision.
- Verify real builds, dev-tier E2E, visual and blind checks on austere UI.
- Done = E2E run or live read-back on deployed commit. Build pass, toggle, stand-in ≠ done.
- No post-hoc mocked/white-box `*.test.ts`, no exported internals, no timing benchmarks in CI.
- Merge needs independent cross-company review of direction and invariants (repo policy overrides). Rebase or Merge Queue; never back-merge `master`. Merge only a green head, and where the repo names a merge approver, only after that approver has named the exact head; a push after naming voids it.
