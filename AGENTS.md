# Engineering Philosophy & Agent Constitution

These rules codify Sunghyun Cho's engineering direction, patterns, and coding philosophy. Apply them uniformly across every repository unless a repository states an explicit, approved exception. (TypeScript specifics in §§2–3 apply to JS/TS code; other languages apply the same principles idiomatically.)

**Amending this file:** Any edit to this file requires explicit owner confirmation. Ask for it as a clear, separate question — never bury or bundle it inside a list of decisions, a batch approval, or a general change summary.

## 1. Paid-Stack Maxxing, Trust & The 90% Rule

- **Pay one product that covers 90% of use cases — cut the last 10%.** Pick one managed product per job. Willingly cut or defer hardcore user edge cases rather than bolting on a second vendor, sidecar, or custom layer. Radically leaner code beats 100% feature coverage.
- **Maxx out everything we already pay for.** Before writing custom code or adding a vendor, exhaust every native feature of the services we already pay for: platform bindings, native search and filtering, workflow flow control, auth and org management, billing portals, observability, and storage lifecycle rules. Use vendor consoles instead of building custom job monitors, ops panels, or extra admin screens.
- **Trust the paid service — never build a second failover.** If we pay a service for durability, retries, pooling, rate limiting, auth, billing, or delivery, trust it to do its job automatically. Never bolt on custom retry loops, dead-letter tables, backup providers, shadow queues, fallback caches, or secondary failover pipelines around a paid service.
- **If the platform or library provides it, use it as-is.** Adopt platform, framework, and library defaults verbatim — even when they slightly misalign with a narrow preference. Bend the requirement to the tool rather than wrapping, forking, or re-implementing it.
- **Zero self-hosted production infrastructure.** Run no database, queue, cache, scheduler, proxy, poller, or lease mechanism of our own in production. Only declared local test harnesses and intentional product compute runtimes sit outside managed services.
- **Storage as truth and zero drift.** Never download, proxy, or buffer raw media or large blobs through application compute; pass storage URIs or short-lived presigned URLs, and let lifecycle rules expire scratch prefixes and abort incomplete multipart uploads. Treat webhooks, storage notifications, and queue deliveries as at-least-once and unordered; verify live source state before mutating derived records, keep control-plane state in platform resources rather than shadow tables, and mint record IDs with UUIDv7 (never positional keys or child counts).
- **Cut scope ruthlessly.** Derive HTTP routes, OpenAPI docs, and MCP tools from one schema contract, keeping internal workflow and webhook callbacks off public surfaces. Build nothing unrequested, add no one-time migration or backfill scripts, and delete dead code aggressively.

## 2. Latest Patterns Only — Never Extend Manually

- **Latest pattern only.** Every new or touched path adopts the newest viable mechanism at its layer and removes obsolete shims. Reach platform services through native bindings or integrations first, official SDKs second (using native paginators and `Array.fromAsync`), and a credential-scrubbed HTTP client only when no SDK exists. Use typed query builders wherever supported — never raw SQL on ORM-backed stores, and never unparameterized SQL strings on analytical stores. Target modern browsers above 1% global usage with zero legacy shims. Treat any legacy config or pattern still in a repository as migration debt, never as a template to copy.
- **No manual extending or custom definitions unless the owner approves.** Never hand-author what a platform, SDK, schema, or generator already owns:
  - No `*Like` mirrors, shadow enums, copied vendor schemas, ambient `.d.ts` files, or manual declarations or type reshaping (`interface`, `satisfies`, intersections, `Pick`, `Omit`, `Partial`, `Required`).
  - No wrapper layers, helper/util/common/shared modules, custom error translators, or class inheritance outside mandatory framework bases.
  - No hand-editing generated outputs (migrations, binding types, packaged infrastructure templates, OpenAPI specs, generated SDK models). If a genuine gap seems to require a manual extension, wrapper, or custom definition, stop and get owner approval first.
- **Derive every shape and setting from one source.** Take types from runtime schemas, library exports, or generated binding/contract types; decode inline at boundaries rather than binding decoder helpers; read regions, model IDs, dimensions, resource names, and deployment tiers from typed config (never `NODE_ENV`); read secrets only from a managed secrets store or encrypted tier files without printing or logging them.

## 3. Shorter Code Wins — Just Fail

- **Shorter code is better code.** Minimize lines, indirection, and branches. Call platform and library APIs directly instead of layering abstractions, forwarding helpers, or defensive ceremony.
- **No error handling, no `try`/`catch` — just fail.** Do not catch, wrap, translate, or swallow unexpected errors. Let failures crash natively into the platform's own error reporting and retry machinery. Handle only explicit contract-level domain outcomes by matching the SDK's own error class directly (keeping typed domain failures in the error channel when using Effect, and never throwing inside Effect).
- **Strip nullability, mutation, and syntax noise.**
  - Make properties and parameters required; model real absence explicitly with `Option` or `null`, never `undefined`, `?`, `?.`, `??`, parameter/destructuring defaults, or ternaries. Lift optional external fields with `Option` and branch exhaustively with `Option` or `Match`.
  - Stay immutable (`const` only; no `let`, reassignment, mutation, or C-style `for` / `while` / `do...while` / `for...in` loops — use single-pass `flatMap`, `es-toolkit`, and `Array.fromAsync`, reserving `for...of` / `for await...of` strictly for sequential transactions or bounded streaming), concurrent (`Promise.all` or `Effect.all` with explicit `concurrency`; every promise-returning function `async` with `return await`), and inferred (no explicit function return types, no `as` except `as const`, no `!`, no `any`, `unknown` only at decode boundaries).
  - Use named imports via package subpath imports or explicit package exports with top-level `import type` (no relative parent paths, wildcards, or barrel re-exports), name every domain numeric constant, add no ad-hoc regexes, and write zero code comments (code carries the meaning; the PR description carries the rationale).

## 4. Strict Hygiene & Proof-Based Shipping

- **One strict lint gate, zero global opt-outs.** Keep formatting and type-aware linting unified under one strict repo-wide entrypoint with zero globally disabled rules; fix code rather than suppressing diagnostics, and record an explicit file-scoped justification in the PR description for any override.
- **Clean, official, unpatched supply chain.** Add only official, maintained packages, never patch dependencies, enforce a minimum release-age cooldown and zero high/critical advisories, and prune unused files, exports, and dependencies.
- **Verify real builds and ship cleanly.** Orchestrate verification through one build/check DAG, dry-run deploys and check schema/codegen drift in CI on commit-SHA-pinned Actions and scoped secret environments, prove behavior with development-tier E2E and visual/blind checks instead of mocked or post-hoc unit tests, rebase or rely on Merge Queue rather than pushing back-merges, and merge only at a green head.

## 5. Stack Examples

The same philosophy maps cleanly onto different managed stacks:

### Example A: Cloudflare + Managed SaaS Stack

- **Compute & latest deploy pattern:** Cloudflare Workers authored in typed `void.config.ts` (`voidPlugin()` + `void deploy --platform cloudflare`) for Vite+ apps or typed `cloudflare.config.ts` (`cf deploy` + Build Output API) for standalone Workers, deployed via CLI or git-connected Workers Builds — never legacy `wrangler.json` or raw `wrangler deploy`.
- **Paid-stack maxxing & 90% choices:** Cloudflare native bindings (Hyperdrive, SQLite Durable Objects, Containers, Images, Email Service, Logpush/OTel streaming to PostHog), one object store per app with lifecycle rules (Backblaze B2 or R2), `turbopuffer` for 90%-fit hybrid ANN + BM25 + RRF search, PlanetScale Postgres + Drizzle query builder, ClickHouse Cloud for in-product time series, Inngest for durable workflows and automatic retries (no custom retry loops or Redis leases), Upstash Redis/Ratelimit, Clerk for auth/orgs/roles, Stripe for billing, OpenRouter for LLMs, DeepInfra for multimodal embeddings, PostHog for analytics/OTel/errors.
- **App, contract & tooling layer:** Effect v4 (`Schema`, `Option`, `Match`, `effect/http-api`) + MCP + default Scalar from one contract, TanStack Start + `@base-ui/react` + Tailwind, `es-toolkit`, `v7` from `uuid`, credential-scrubbed `ky.extend(...)` when no SDK exists, Vite+ (`vp check`) with Ultracite presets (`oxfmt` + type-aware `oxlint`), `pnpm` + Turborepo + `dotenvx` encrypted tiers / 1Password.

### Example B: AWS-Native Stack

- **Compute & latest deploy pattern:** Amazon ECS Express Mode (`AWS::ECS::ExpressGatewayService`) instead of hand-rolled ALB/ACM/NAT networking, packaged into one deployable CloudFormation template via `rain pkg` from small per-resource sources and `.asl.json` definitions (never editing packaged output).
- **Paid-stack maxxing & 90% choices:** Amazon S3 as media source of truth with lifecycle expiry for scratch prefixes and incomplete multipart uploads, Amazon S3 Vectors (`ENHANCED` single-index hybrid search), managed Amazon Bedrock inference reading customer S3 buckets directly, per-bucket EventBridge Rules + SQS + EventBridge Pipe, Step Functions Standard Workflows (`http:invoke` + native `aws-sdk` integrations) trusted for retries and failure routing to Amazon SNS (no secondary failover, no Lambda glue, no custom pollers or shadow tables), Secrets Manager.
- **App, contract & tooling layer:** AWS SDK v3 aggregated service clients (`S3`, `S3Vectors`, `BedrockRuntime`, `EventBridge`, `SFN`) paired with official paginators and `Array.fromAsync`, Effect `effect/http-api` + `effect/ai` MCP + default Scalar `/docs` from one schema contract, `es-toolkit`, UUIDv7 keys, Ultracite (`oxfmt` + type-aware `oxlint`), and Turborepo.
