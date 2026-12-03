---
name: engineering
description: >-
  Pre-code direction gating, project inheritance, contract, data, concurrency,
  consistency, resilience, and model hygiene, behavioral verification, two-lens
  adversarial review, and shipping changes cleanly. Applies alongside root
  AGENTS.md whenever building, verifying, reviewing, opening or driving pull
  requests, merging, or confirming live deployments.
---

# Engineering

Root `AGENTS.md` governs stack choices, subtraction, single-source schemas, error handling, linting, and build/merge hygiene. This skill adds what sits outside `AGENTS.md`: pre-code direction gating, project continuity, contract, concurrency, consistency, and resilience hygiene, behavioral verification, two-lens adversarial review, and shipping conduct.

## Challenge direction and inherit the project

Never treat an issue or ticket as an unquestionable specification. Before writing code, run a direction and necessity gate from first principles of root `AGENTS.md` and these skills: verify the problem is real, confirm it needs to be built, and check whether a paid vendor, native platform or standard API, static asset, or existing canonical module already covers 90% of the need. Stop and recommend cutting, deferring, or redesigning when the premise fails.

Read the repository's manifests, history, active holds, retirement plans, and open or merged pull requests before starting so you continue existing work instead of duplicating sibling branches, fixing already-solved issues, or editing files scheduled for deletion. Claim owned issues cleanly and step back if another live claim owns the work. Never stack independent work onto obsolete, disputed, or delayed branches, never bundle unrelated rewrites into urgent fixes, and never churn shared lockfiles for zero-advisory, zero-bug patch bumps during active holds or on dependencies that should be deleted instead.

## Data, contracts, privacy, and model calls

Keep telemetry separate from product data stores, honor tenant boundaries and embedding retention limits, and never ask for calendar access in sign-in flows. Evolve public wire contracts and published SDKs additively across independently deployed services so deploy skew never causes outages. Keep historical persistence schemas decoupled from live runtime adapter schemas so runtime tightening never breaks stored records and adapter convenience never weakens persistence validation. Adopt standard libraries and native internationalization APIs instead of hand-maintaining partial subsets of external standards, and read live vendor pricing and catalogs from the vendor rather than hardcoding mirrors. Validate prerequisites before allocating expensive resources and release allocated resources unconditionally on failure.

Route product model calls through the project's gateway, prove relied-on model behavior with a live call on the production route, and size compute by real unit economics.

Structure LLM outputs and tool contracts for autoregressive decoding: place each schema field before fields that depend on it, model required-but-absent fields as required and `.nullable()` rather than `.optional()` (some providers silently omit optional keys), keep `maxLength`, array maximums, and open record maps out of model-filled schemas (enforcing caps in prompts and code), and write tool errors that name the concrete alternative call rather than stating a bare constraint. Read [stack and vendor gotchas](references/stack-and-vendors.md) before building on or debugging runtimes, build tools, model providers, or hosted services.

## Concurrency, consistency, and resilience

Design concurrent, distributed, and stateful paths so every operation terminates cleanly, preserves ordering where correctness demands it, and isolates optional failures without violating root `AGENTS.md`.

- **Liveness.** Pair every safety invariant with a liveness guarantee that valid work eventually completes or reaches an explicit terminal failure state, so no operation stalls in unbounded waits, infinite spinners, or stuck pending jobs. Propagate deadlines, cancellation signals, and bounded timeouts across every network, queue, and workflow hop, prevent starvation and livelock through fair scheduling and managed platform retries with jitter (never hand-rolled retry loops), and verify termination and recovery under slow links, restarts, and partial failures.
- **Deadlock freedom.** Eliminate locks first through immutable data, single-owner actors, atomic conditional writes, and idempotent state transitions. Never hold database transactions, row locks, or mutexes across network calls, external I/O, or user input. When multi-resource locking is unavoidable, enforce one strict global acquisition order to break circular wait, keep critical sections minimal, set bounded lock and statement timeouts, and prevent pool or async deadlocks where a parent holds a connection, worker slot, or channel while awaiting a child competing for the same bounded pool.
- **Linearizability.** Classify explicitly which state boundaries require linearizability (auth and permissions, billing and quotas, unique claims, state-machine transitions, and read-your-own-writes after mutations) and which read views tolerate bounded staleness or eventual consistency (search indexes, analytics, feeds). Never treat caches, read replicas, async webhooks, or multi-step read-modify-write sequences as linearizable; enforce linearizability at the authoritative store via single-statement atomic conditional updates, compare-and-swap, strict transactions, single-writer actors, or primary reads. Guard at-least-once, unordered deliveries (webhooks, queues, optimistic UI replies) with monotonic versions, fencing tokens, and live source-state checks so stale events never overwrite newer state, and reconcile client reads from authoritative write responses or session consistency tokens to preserve read-your-writes.
- **Graceful degradation.** Isolate non-critical enrichments, optional integrations, and secondary panels behind narrow blast-radius boundaries so optional failures degrade cleanly to an explicit unavailable state without cascading into core flows. Stay strictly aligned with root `AGENTS.md`: never swallow unexpected errors, mask failed reads as empty data, or build shadow caches and secondary failover providers around managed services.

## Prove real behavior

Wait on real observable events rather than arbitrary sleeps, and reproduce every bug with a failing check before fixing its root cause. Execute non-production checks in isolated development environments with isolated test browsers so expected failures never hit production telemetry or alerts. Prove behavior with live development-tier end-to-end and visual checks, never with sprawling post-hoc mocked or white-box unit and property suites. Never export private internals or alter production schemas and copy just to satisfy tests, never keep dead code alive through tests or manual dead-code entries, and keep static CI gates free of timing microbenchmarks and broken clean-checkout codegen order.

Guard against vacuously true passes in tests, CI gates, authorization, and policy validation. Universal checks (`[].every`, `ALL`, loops over zero items) and implications (`if (x) assert(y)`) evaluate to true when the domain is empty or the precondition never fires. Require non-empty witnesses, executed branch counts, or expected match counts before asserting universal invariants, treat zero-file CI globs, empty permission lists, and filtered-out inputs as explicit failures unless emptiness is an intentionally modeled valid state, and prove every check fails when the invariant breaks (red before green, or counterexamples alongside positive cases). When a generative check is genuinely warranted on pure domain invariants, verify non-vacuous input distributions, real shrinking, and deterministic replay.

Challenge every product change with one independent black-box edge-case round, proving each check catches regressions in CI and fixing genuine flaws in the application rather than weakening verification.

Run every check at the cheapest tier that genuinely proves the real user or caller contract without mocking away the system under test (preferring development-tier end-to-end and visual checks for integrated product behavior per `AGENTS.md` §4, and using pure-logic or DOM tiers only where they prove a self-contained contract honestly), asserting observable behavior rather than code existence, exact copy, or self-referential snapshots. Never auto-generate tests via hooks or CI. Never derive a test's delete target from `os.homedir()`, `HOME`, `XDG_*`, or `process.cwd()`; delete only the temporary directory explicitly created and recorded by the test, because a throwing `beforeEach` still runs `afterEach`. Read [testing gotchas](references/testing.md) before writing or debugging Playwright, Vitest, Bun, process, or timezone specs.

Execute the black-box edge-case round in four steps:

1. Once the pull request is open, spawn one independent strong-model child to write roughly ten black-box edge-case tests covering mainstream changed behavior from expected behavior alone.
2. Commit each test paired with an inverted copy that must fail, proving non-vacuous detection from a CI run that actually executed it.
3. Fix genuine application defects in the app rather than weakening tests, and record pre-existing base failures explicitly.
4. Keep only tests that caught a defect or cover an otherwise-untested main path (never discarding a test before it executes cleanly past compile and lint), and summarize the kept tests and final-head results in the pull request description.

## Two-lens adversarial review

Single-pass diff-only reviews miss wrong premises and unnecessary scope. Require two independent adversarial reviewers running models from a different company than the authoring model (or distinct providers when no authoring model is recorded), each reconsidering the change from first principles of root `AGENTS.md` and these skills:

- **Lens 1 (Direction and Necessity):** Challenge whether the change is the right direction, whether it needs to be built at all, whether a paid service, native platform feature, static asset, or canonical module already covers 90%, whether it passes the Deletion Test, and whether it aligns with root `AGENTS.md` and these skills. Never assume a pull request should exist.
- **Lens 2 (Deep Code and Invariants):** Audit every changed line and surrounding call site for correctness bugs, liveness and deadlock hazards, linearizability and concurrency races, vacuously true guards or checks, silent truncation, security and tenant boundary leaks, contract and schema drift, and convention violations.

Deliver one decisive review with grounded file-and-line evidence and zero rubber-stamping. Run both lenses in a single round per pull request: after their reports, whatever the verdict, fix or answer every finding and merge at a green head with no re-review and no new round for a redesign or base move, stating in the pull request description when a fix changes the design rather than patching it.

## Ship and verify live

Scale proof to risk: product, CLI, persistence, and UI changes need live behavioral, visual, and edge-case proof; infrastructure changes need live-environment proof; pure prose needs neither. Wire live platform registrations, webhooks, and typed tier profiles alongside the code using them. Treat tokens and machine hours as money: run changed-scope checks only, and full CI once at the final head. Respect hooks and uncommitted work, keep personal tooling out of shared trees, and open draft pull requests with `Author model:` attribution.

Drive pull requests to green autonomously from real CI logs, answering review threads with `<model name> (<effort level>): `. Verify file-disjoint batches locally on an unpushed merged tree before queuing, and isolate risky shared-core changes. Confirm the live served artifact after release because merge order is not deploy order, settle touched issues with evidence, and turn recurring friction into durable fixes.

Claim source issues with `claimed by <branch>` once the branch exists, stopping if a competing live claim already owns the work; name branches `<type>/<issue>-<slug>` (or `<type>/<slug>`), commit conventionally, push after each commit, and place each issue-closing reference on its own line. Where multiple actors share one code-host account, read reviews by timestamp rather than author. Read [Git and GitHub gotchas](references/git-and-github.md) before parsing `gh api` output, changing workflows or required checks, pushing stacked branches, using Merge Queue, or verifying deployments.
