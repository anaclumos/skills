---
name: refactor
description: >-
  Day-One architectural convergence, entropy reduction, module decoupling, and
  batched issue filing or closed-loop simplification under root AGENTS.md. Use
  when auditing or normalizing a codebase, filing refactoring issues,
  eliminating duplicate implementations or circular dependencies, applying the
  Deletion Test, or running autonomous refactoring rounds.
---

# Refactor

Systematically reduce architectural entropy and converge the codebase toward the lean, structured state root `AGENTS.md` defines, making it easy to understand, maintain, and scale across parallel agent development.

## Day-One convergence

Assume today is the product's first day while knowing every real requirement, business constraint, and product form. Envision the ideal `AGENTS.md` architecture under those realities, then converge toward it through safe, incremental, verifiable batches.

Preserve genuine external contracts and data compatibility while actively flagging last-10% edge-case workarounds as candidates to cut or bend to the platform.

## Architectural properties

- **Canonical semantics.** Keep one authoritative implementation per business concept. Collapse parallel legacy implementations, duplicate logic, shadow types, shadow tables, split status flags, and coexisting technical solutions so undeclared fields never leak through object spreads. Confirm live read paths before spending effort polishing dead or unrendered data.
- **Deep modules, platform first.** Following John Ousterhout's *A Philosophy of Software Design*, treat managed services, platform bindings, and official SDKs as the deepest modules. Reserve internal deep modules strictly for irreducible domain logic, never for wrapping storage, frameworks, or external services.
- **Clean boundaries and locality of change.** Separate domain logic from UI presentation with clear module ownership and dependency direction. Eliminate circular dependencies, cross-layer access, shared mutable state, and shotgun surgery across unrelated files. Never run mechanical mass sweeps across files, internal notes, or historical changelogs to mask an overly rigid schema, contract, renderer, or missing static check; fix the structural boundary once.
- **The Deletion Test.** Challenge every abstraction layer: if deleted and callers call the platform, SDK, or canonical module directly, does complexity disappear or spread? Keep only layers that encapsulate irreducible complexity.
- **Cut runtime-fighting patterns.** Delete duplicate state, parallel booleans, runtime type branches replaceable by unions or schemas, sequential awaits of independent work, custom retry wrappers, broad catches or 200-OK swallowers that mask real failures and defeat managed retries, racy pre-run cleanup sweeps that hide resource leaks, database locks held across network calls, manual root task enumerations that bypass package DAGs, and effects that fight the runtime (such as a `useEffect` syncing derived state).

## Minesweep modes and pruning rules

Select the narrowest sweep mode that fits the ask, applying only edits the owner approves:

- **Full mode:** Audits hand-rolled code, abstractions, slop patterns, and low-value tests (tests that assert mocks, restate the compiler, or belong on a cheaper tier).
- **Diet mode:** Cuts hand-rolled code, wrappers, and needless abstractions while skipping slop patterns and test audits.
- **Structure mode (read-only):** Produces at most two material simplifications per interface, persistent state, or lifecycle, each citing exact code and callers.

Apply two hard pruning axioms:

- **Every requirement is arbitrary:** Hand-shipped code replaceable by a popular maintained library is a finding even if that library is not yet installed or behaves slightly differently; record the exact behavior change so the owner can decide.
- **No hand-shipped guards:** Deny-lists, allowlists, manual type-guard functions, manual shape checks, and defensive checks belong in schemas, maintained libraries, or the platform; delete guards that cannot fire.

Treat mechanical grep hits as a floor, then judge on the code itself (fanning out by area on large scopes). Format each finding with four items: the code, its replacement, the ownership removed, and any behavior change. Do not flag shorter spellings, stylistic shape preferences, narrowing a declared union, hypothetical callers, or fixes that add indirection. Verify dead-code tool hints in every mode CI runs; `knip` computes redundant-entry hints in default mode, whereas under `--production` an entry's `!` suffix is what keeps a file counted.

## Issue mode by default

Default to issue mode unless explicitly asked to edit code. Understand the real business, history, dependencies, state ownership, and `AGENTS.md` drift first, then group similar items into coherent, independently verifiable batches. File one overarching issue covering the overall convergence scope, batch order, and any pending product decisions, 10% scope cuts, or breaking migrations, and file each batch as a sub-issue under it. Stop after filing without changing the repository unless asked to execute.

## Closed-loop autonomous governance

When asked to execute refactoring directly or work through filed batches, run continuous closed loops: pick the lowest-complexity convergence, establish a real behavioral baseline, migrate every caller in a complete batch, delete every replaced implementation, verify through two-lens adversarial review and real static/E2E checks, and lock out regression through types, lint, or CI constraints. Never leave half-migrated abstractions alongside old callers, never silence contract, lint, or dead-code sweeps with permanent per-key exceptions or self-approved exception rules, and audit every consumer and interpolation site before changing shared constants.

Do not over-abstract, shuffle directories without value, golf away readability, or merge distinct domain concepts for uniformity. Run in an isolated Git worktree with independent commits per batch, putting rationale in commit and pull request descriptions and keeping working maps, progress logs, and pending-decision queues outside the committed tree. Defer product decisions, 10% scope cuts, and breaking migrations as pending confirmation and keep executing remaining safe rounds until convergence, budget limit, or no safe improvements remain.
