---
name: engineering
description: >-
  Project inheritance, data and model hygiene, behavioral verification,
  edge-case passes, and shipping changes cleanly. Applies alongside root
  AGENTS.md whenever building, verifying, opening or driving pull requests,
  merging, or confirming live deployments.
---

# Engineering

Root `AGENTS.md` governs stack choices, subtraction, single-source schemas, error handling, linting, and build/merge hygiene. This skill adds what sits outside `AGENTS.md`: project continuity, runtime data hygiene, adversarial verification, and shipping conduct.

## Inherit the project

Read the repository's manifests, history, and open or merged pull requests before starting so you continue existing work instead of duplicating it. Claim owned issues cleanly and step back if another live claim owns the work.

## Data, privacy, and model calls

Keep telemetry separate from product data stores, honor tenant boundaries and embedding retention limits, and never ask for calendar access in sign-in flows. Route product model calls through the project's gateway, prove relied-on model behavior with a live call on the production route, and size compute by real unit economics.

## Prove real behavior

Wait on real observable events rather than arbitrary sleeps, and reproduce every bug with a failing check before fixing its root cause. Execute non-production checks in isolated development environments with isolated test browsers so expected failures never hit production telemetry or alerts.

Challenge every product change with one independent black-box edge-case round, proving each check catches regressions in CI and fixing genuine flaws in the application rather than weakening verification.

## Ship and verify live

Scale proof to risk: product changes need behavioral and edge-case proof, infrastructure changes need live-environment proof, and prose changes need neither. Respect hooks and uncommitted work, keep personal tooling out of shared trees, and open draft pull requests with explicit `Author model:` attribution.

Drive pull requests to green autonomously from real CI logs, answering review threads with `<model name> (<effort level>): `. Verify file-disjoint batches locally on an unpushed merged tree before queuing them, and isolate risky shared-core changes. Confirm the live served artifact after release because merge order is not deploy order, settle touched issues with evidence, and convert recurring friction into durable fixes.
