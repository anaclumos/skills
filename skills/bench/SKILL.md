---
name: bench
description: >-
  Benchmarks, model and retrieval evaluation, scoring, baselines, canaries,
  LLM judges, grading, load testing, latency comparisons, research loops, and
  model ports, exports, or quantization.
---

# Bench

Treat every benchmark, evaluation, and load test as a scientific measurement: lock the protocol, eliminate leakage, verify execution end to end, and report only reproducible numbers.

## Execution and provenance

- Send the full run's request shape in every canary and verify nonzero result counts, never HTTP 200 alone.
- Fail fast on the first failed query, and trust the run's result file over its process exit status. Count a dataset as fully scored only when its scored query IDs match the expected suite completely and its error map is empty (never trusting a nonzero count alone on a stopped run).
- Set `backoffLimit: 0` on fail-fast Kubernetes benchmark Jobs so a retry does not resend traffic after a stop or overwrite the stopped run's result file.
- Record the suite digest, target endpoint, version hash, and build identifier in every result artifact alongside proof that inputs were indexed correctly.
- Publish a score only from its run's result file on a recorded build with zero failed queries, and verify every prose claim about what a score measures against the actual run code.

## Scientific rigor and anti-leakage

- Compare scores only across matching judge, protocol, query unit, environment, population, depth, and metric.
- Count an improvement only when it exceeds the noise floor of clean repeats, rank candidates by their worst clean score, and compare candidates with a paired per-query test over the full set.
- Fix questions, gold answers, and labels before running any search, never generating ground truth from the system under test.
- Mine dev splits freely while keeping a sealed test split unread until one final measurement, and reject per-benchmark tricks that exploit incidental dataset artifacts.
- Treat a benchmark as real load: if the service cannot sustain it, fix the service rather than throttling or shrinking the benchmark. Fire load tests unthrottled from inside the service's cluster.
- Require LLM judges to cite exact substrings of the evidence they saw, and grade evaluation rows yourself against a written rubric instead of delegating grading to the owner.
- Select iterations in a research loop on the complete development suite's combined score (keeping the sealed test split untouched until final measurement) and change scoring definitions only at epoch boundaries.
- Accept a model port, export, or quantization only on cosine similarity against a stated reference output, gated by a measured floor.

## Retrieval evaluation

- Pass candidate IDs for closed-choice datasets as a retrieve-time filter, never as a post-filter.
- Send write probes to a scratch collection, since ingesting into a scored collection shifts every BM25 score through IDF.
- Count a metadata-filter test case only after proving offline that its filter excludes a result the query terms alone surface.
- Split captions and metadata explicitly on `"\n"` in Python runners, since `str.splitlines()` also splits on U+2028 and other Unicode line separators.

## Model-call grading gotchas

- Configure one-word LLM graders with reasoning enabled at low reasoning effort and an output cap of roughly 2,000 tokens, or replies truncate into unreadable output.
- Claude models routed through OpenRouter accept only temperature `1` and refuse disabled reasoning, so no parameter combination makes them deterministic.
- When manually pausing and resuming an offline benchmark runner after an HTTP 429 from a model router (never as a custom production retry loop, which `AGENTS.md` §1 forbids), resume only after two 200 probes spaced 60 seconds apart and a quiet cooldown window.
