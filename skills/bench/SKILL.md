---
name: bench
description: >-
  Benchmarks, evals, LLM judges, baselines, canaries, load/latency tests,
  research loops, and model ports or quantization.
---

# Bench

Treat every benchmark, evaluation, and ablation as a scientific measurement: lock the protocol first, eliminate leakage, verify end-to-end execution, and report only reproducible numbers.

## Execution and provenance

- Send the full request shape in every canary and verify nonzero result counts (never HTTP 200 alone). Fail fast on the first failed query, trust the scored result artifact over exit status, and set `backoffLimit: 0` on fail-fast Kubernetes benchmark jobs.
- Record suite digest, endpoint, version/commit hash, and build identifier in every result artifact, and publish scores only from complete zero-error runs verified against the run code.

## Scientific rigor and anti-leakage

- Pre-register rubrics, gold answers, and prune/selection rules before running. Compare scores only across matching judge, protocol, environment, population, depth, and metric.
- Count improvements only when they clear the noise floor across clean isolated replicates, and inspect full transcripts/artifacts for context, branch, or dataset leakage before unblinding.
- Keep sealed test splits unread until final measurement; require blinded judges from a separate model family to cite concrete evidence from stripped artifacts.
- Treat load tests as real load (fix the service rather than shrinking the benchmark), pass closed-choice retrieval candidates as retrieve-time filters (not post-filters), and run write probes on scratch collections so IDF never drifts.
- Split text explicitly on `"\n"` in Python runners (`str.splitlines()` splits on U+2028). Give one-word LLM graders low reasoning effort with ~2,000 output token headroom so replies never truncate.
