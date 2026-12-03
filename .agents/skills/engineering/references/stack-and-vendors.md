# Stack, Tooling, and Vendor Gotchas

## Dependencies and sizing

- Cargo ignores `registry.global-min-publish-age` unless `-Zmin-publish-age` is passed; verify new crate publish ages manually before locking, and build in CI with `--locked`.
- Ground dependency behavior claims in actual locked source (for Rust crates, inspect `https://static.crates.io/crates/<name>/<name>-<version>.crate`).
- Start a `cargo update -p <crate> --precise` hold-back from the previous lockfile and apply only the desired updates so ranged edges do not drift.
- Use `oxc-parser` for TypeScript AST parsing (TypeScript 7 has no JS compiler API).
- Never silence framework security advisories with opt-out bypass environment variables; upgrade past the advisory.
- Size servers by RAM per dollar and CI runners by jobs finished per hour per dollar.
- Route video and large media through a paid media/streaming tier rather than a plain self-serve CDN.

## Runtimes and build tooling

- **Bun:** Killed `Bun.spawn` / `Bun.spawnSync` returns `exitCode: null`, and `process.exit(null)` exits 0; treat a `null` `exitCode` explicitly as `1` (without using `??`, which `AGENTS.md` §3 forbids). `Bun.spawnSync` has no `input` option. `Bun.spawn`, `Bun.spawnSync`, and `new Worker` without explicit `env` ignore later `process.env` mutations; pass `env: { ...process.env }`. `Bun.write` ignores `mode` for strings (leaving 0664); create `0600` secret files restrictively from the first write via `node:fs` (`mode: 0o600`), never writing permissively and running `chmod` afterward. `Bun.serve` drops connections idle for 10 seconds unless `idleTimeout: 0`. Files under `node_modules/.bun/` are hardlinks into the global cache; never edit them in place.
- **`ky`:** Retries nothing under Bun (network error checks miss Bun fetch rejections). `timeout` ends at response headers; pass `AbortSignal.timeout` as `signal` to bound body reads.
- **Zod 4:** Use `.prefault({})` on nested config objects because `.default({})` skips nested field defaults.
- **TanStack Router / Start and `nuqs`:** Wrapping generic `Link` breaks `tsc`; export a shared `activeOptions` constant instead. Order route options as `validateSearch`, `loaderDeps`, `loader`, `head`, then components (`head` before `loader` types loader data as `never`). Every `nuqs` search-param write reruns the route loader; guard paid calls on `cause: 'stay'`. TanStack Start server-function errors return HTTP 200; inspect the seroval payload.
- **Turborepo, Vite+, Oxlint, and React Compiler:** Turborepo restores only declared `outputs`; give generated files consumed by other tasks their own task. `vp run` caching can replay a passing `tsc` across type errors and kills sibling tasks on first failure (run failing-first shards independently). Oxlint type-aware rules require `oxlint-tsgolint` and `typeAware: true`, or a green check proves none of them. React Compiler with `panicThreshold: 'none'` silently skips rule-breaking components; verify `_c(<n>)` in compiled output.
- **Next.js 16:** Version-matched docs ship inside `node_modules/next/dist/docs`. Next.js proxy buffers bodies only up to `proxyClientMaxBodySize` (10 MB default) and forwards truncated payloads with only a server warning; reject oversized `content-length` with 413 and missing lengths with 411.
- **Packaging, IaC, and systems:** `npm 11` publish drops `bin` entries starting with `./`. npm trusted publishing requires GitHub-hosted runners and breaks silently if the workflow file is renamed. `mise` aqua entries can omit `linux/arm64` (e.g. `rain`); fall back to the `github:` backend on ARM CI. `rain pkg -o` swallows write errors and exits 0 if the target directory is missing; create the folder first and redirect stdout. On Unix, `recv(2)` with `SO_RCVTIMEO` is not restarted on signals; bare Rust `read` must retry `ErrorKind::Interrupted` (`read_exact`, `read_to_end`, and `read_line` already retry).

## Hosted vendors and SDKs

### Vercel

- Deploy production from GitHub Actions with Git auto-deployments and previews disabled when using CI-gated releases.
- `vercel build` on arm64 marks functions arm64 (`vercel.json` has no function architecture setting); run prebuilt `x86_64` builds on an `x86_64` runner rather than hand-editing generated `.vc-config.json` outputs.
- `vercel pull` writes `[SENSITIVE]` placeholders; read sensitive values from encrypted tiers in CI.
- `DELETE /v9/projects/<project>/link` stops push builds on a parked project (Deployment Policy overrides still post failing statuses).
- Deployment OIDC tokens arrive only in `x-vercel-oidc-token` and reach AI Gateway from Vercel builds/deployments only, never GitHub Actions. Team Zero Data Retention blocks AI Gateway's batch API. AI Gateway cuts streams around 785 seconds regardless of `maxDuration`.
- Vercel's managed Bun lags upstream (`node:crypto`'s `randomUUIDv7` crashes at load; use `v7` from `uuid`).
- Before dropping a database column, check running/pending Workflow DevKit runs by `deploymentId` (runs pin to their starting deployment). Push-mode Queues deliver only to the publishing deployment.
- `BLOCKED_PACKAGE` build failures mean Vercel rejected a lockfile version with a critical advisory. Observability tokens must be team-scoped (project-scoped returns 404).

### Model providers, AI SDK, and MCP

- **Anthropic / OpenRouter:** Send explicit `cache_control` on every Claude call through OpenRouter or nothing caches. Keep BYOK Anthropic calls free of OpenRouter provider preferences and per-request `zdr` (either routes off BYOK). Anthropic rejects tuples in tool schemas; use `Schema.Array(x).check(Schema.isNonEmpty())`, not `NonEmptyArray`.
- **OpenAI and MCP:** OpenAI rejects Unicode property escapes (e.g. `\p{M}`) in MCP tool schema patterns. ChatGPT flags MCP tool descriptions explaining *when* to invoke a tool; put routing guidance in server instructions. MCP tool annotations default to destructive and open-world; set explicit hints on every tool.
- **AI SDK:** `toolResults` holds only the final step, and thrown tool errors become `tool-error` parts; inspect every step. Forward each tool's `abortSignal` to nested model calls because the loop does not abort running `execute` handlers.
- **DeepInfra and Hugging Face:** EmbeddingGemma 2 samples at most 32 frames across clips >32s, rejects audio >30s, and rejects `video/mp4` URLs in `audio_url` parts (pass `audio/mp4` bytes). DeepInfra bills `flex` requests at standard rates on non-flex models without echoing the billed tier; verify on the Usage page. Hugging Face endpoint updates without `revision` redeploy every replica at HEAD.

### Cloudflare

- Workers Vite builds resolve the `browser` export condition; check Workers-only failures there first.
- A Worker fetching its own Custom Domain gets 522; use a service binding.
- Through Hyperdrive, set `prepare: false` on `@effect/sql-pg` (Hyperdrive drops connections past 100 named prepared statements).
- Global strict rate limits require a Durable Object (the Rate Limiting binding counts per PoP).
- Workers Free silently drops OTLP exports (use the telemetry query API) and caps requests at 10 ms CPU, 50 subrequests, and 5 Cron Triggers per account. Workers allow 64 MiB uncompressed on both plans.
- Workers Observability caps grouped results; count specific upstream statuses by grouping on `http.response.status_code`.
- Accounts cap at 6 pending zones (error 1118); batch bulk domain migrations and expect a brief outage while each pending zone activates and issues its certificate.
- Cloudflare Email Service accepts no idempotency key; claim sends before calling it inside retried workflows.
- Workers throw `TypeError` on `fetch(..., { redirect: "error" })` (used by Connect-Web and Better Auth OAuth); override to `redirect: "manual"` via a custom `fetch` option.
- Void Workers must list Custom Domains under `routes` with `custom_domain: true` and the serving host first, because Void probes `/__void/ready` on the first listed domain without following redirects. Void 1.5 refuses Void routing rules on frameworks owning their Worker handler (e.g. TanStack Start) and queue bindings not derived from source.

### ClickHouse, PostHog, Sentry, and Firecrawl

- **ClickHouse:** Set `max_execution_time` on every ad-hoc production read (queries outlive dead HTTP clients). Use `@clickhouse/client-web` on Workers (`@clickhouse/client` hangs on workerd) and disable the JS logger (WARN can echo credentials). Read JSON money values with `toDecimal64(JSONExtractRaw(...), 8)`, never `JSONExtractFloat`. Column-named SELECT aliases shadow the column across the whole query including `WHERE`. `GRANT` on a missing table succeeds silently, and wildcards work only unquoted. Refreshable views run at `CREATE` (setup only needs `SYSTEM WAIT VIEW`); materialized views fed by INSERT-only users require `DEFINER = CURRENT_USER SQL SECURITY DEFINER`. With `CLICKHOUSE_DB` set, container startup runs a loopback-only init server; point health checks at the container's network name, not `localhost`.
- **PostHog and Sentry:** `posthog-node` `captureImmediate` resolves even on refused events (verify via its `fetch` option). HogQL queries cache repeats unless `refresh: 'force_blocking'` is set, and queries without `LIMIT` silently cap at 100 rows. Warehouse full resyncs re-bill every row. `@sentry/cloudflare` caches one client per isolate on its first DSN; pass `cacheClient: false` for a second app surface in one Worker. On Vercel Node functions, pass Sentry's `flush` to `waitUntil` after streamed responses end.
- **Firecrawl:** Origin 404s return `success`; throw when `data.metadata.statusCode >= 400`. Scrapes serve cached copies up to two days old unless `maxAge: 0`, ignore `robots.txt` (crawls honor it and may exceed `limit`), and cannot reach local addresses.

### Auth, workflows, databases, and search

- **Better Auth:** `@better-auth/infra` fails open silently on vendor failure. Organization delete and set-active clear the active org before refusing hooks run; guard in `hooks.before`. Delete users only through Better Auth's API. Failed `sendVerificationOTP` returns 200, and DB errors in `verifyApiKey` masquerade as `INVALID_API_KEY`. Direct `auth.api` calls return `Response` unless `asResponse: false` and bypass rate limiters, `onRequest` hooks, and `disabledPaths`. Member-removal side effects must also hook org leave and user-delete cascade. Revoking an already-revoked refresh token revokes every refresh token for that user/client; short-circuit in `/oauth2/revoke` before hooks. Opaque revocable access tokens require omitting `jwt()` and setting `disableJwtPlugin: true`.
- **Inngest and Temporal:** Inngest resync archives omitted functions and permanently cancels their runs. REST pause accepts only bare function IDs (silently ignoring slugs). `RetryAfterError` still spends retry budget. Gate new steps added to live functions behind a memo field introduced in the same change. Changing a concurrency key releases queued runs simultaneously; ship near an empty queue. Cloudflare Workflows does not replace Inngest flow control. Temporal Lambda serverless workers exclude the Rust SDK.
- **Upstash:** `@upstash/ratelimit` returns `success: true` on timeout. `@upstash/redis` `subscribe` truncates messages at the first newline; publish `JSON.stringify(message)`. Fixed 250MB plans cap databases at 2 search indexes (vs 10 on pay-as-you-go).
- **PlanetScale, Drizzle, SQLite, and vector stores:** PlanetScale's default `postgres` role bypasses RLS; connect as a `NOSUPERUSER NOBYPASSRLS` role. Use PSBouncer port 6432 in deployed URLs (failed 5432 logins can trigger backend kills). Unpaid invoices sleep databases with misleading `branch <id> does not exist` errors. Killed clients leave pooled queries running; cancel via `pg_cancel_backend`. Before generating migrations, probe `drizzle-kit generate` on the default branch (it re-emits other branches' pending drops, and view changes drop grants). `drizzle-kit migrate` can skip migrations while reporting success; verify every journal `when` against `drizzle.__drizzle_migrations.created_at`. `postgres.js` `sql.begin` rethrows query errors even when caught in the callback. Interpolate dates in Drizzle `sql` templates as `date.toISOString()` cast to `::timestamptz`. Opening a live WAL SQLite DB with `immutable=1` misses WAL rows; use `mode=ro`. Qdrant `setPayload` drops `null` keys; use `overwritePayload` only when intentionally replacing the entire point payload (it deletes any omitted fields). `turbopuffer` keys span the entire organization; use one org per environment. Bunny Stream deletes leave files stored and billed until `<guid>/` is deleted from storage.
