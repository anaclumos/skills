---
name: bench
description: Benchmarks, evals, LLM judges, baselines, canaries, load/latency tests, research loops, model ports, quantization.
---

# Bench

- Lock protocol, rubrics, gold answers, selection rules before running.
- Test the grader on correct, plausible but wrong, and empty answers. Compare raw outputs with expected scores before trusting averages.
- Canaries send full request shape; check nonzero results, not HTTP 200. Fail fast on first error; trust scored artifact over exit code; `backoffLimit: 0` on k8s bench jobs.
- Record suite digest, endpoint, commit, build in every artifact. Publish only complete zero-error runs.
- Compare only matching judge, protocol, env, population, depth, metric. Claim gains only above noise floor across isolated replicates.
- Audit transcripts for leakage before unblinding. Sealed test split unread until final. Judges blinded, other model family, cite evidence.
- Load tests are real load: fix service, never shrink test. Closed-choice candidates as retrieve-time filters. Write probes on scratch collections.
- Python: split on `"\n"`, not `splitlines()`. One-word graders: low effort, ~2,000 output tokens.
