---
name: architecture
description: Stack and vendor choice, managed services, storage, webhooks, scope cuts, dependencies, monorepo builds.
---

# Architecture

- One managed product per job covering 90%; cut last 10%. No second vendor, sidecar, custom layer.
- Paid native features first: bindings, managed search, flow control, auth/orgs, billing portals, observability, lifecycle rules. Vendor UI and consoles verbatim; no custom ops panels.
- Trust paid service: no retry loops, catch/200 swallowers, dead-letter tables, backup providers, shadow queues, fallback caches.
- Defaults verbatim; omit default values and redundant config. Bend requirements to tool; never wrap or fork.
- Zero self-hosted prod infra (DB, queue, cache, scheduler, proxy, poller, lease). Exceptions: local test harnesses, product compute.
- Pass storage URIs or presigned URLs; never proxy media through compute. Lifecycle-expire scratch prefixes.
- Webhooks/queues at-least-once, unordered: check live source before mutating derived records. Control-plane state in platform resources. IDs UUIDv7.
- Before "new": search PRs, issues, `master`; extend existing. Deletion Test before code. Customer-facing work first. Routes/OpenAPI/MCP from one schema. Wire contracts additive. Delete dead code. Refactor audits → batched issues unless told to execute.
- Skip Maserati Problems; do unscalable until usage forces fix.
- Deps: official, maintained, unpatched, zero high/critical advisories. One monorepo task runner, SHA-pinned Actions, scoped secret envs.

## Stacks

- **Cloudflare:** `cloudflare.config.ts` + `@cloudflare/vite-plugin`, `cf deploy`, bindings (Hyperdrive, SQLite DO, Containers, Images, Email, Logpush/OTel), B2/R2, `turbopuffer`, PlanetScale Postgres + Drizzle, ClickHouse Cloud, Inngest, Upstash, Clerk, Stripe, OpenRouter, DeepInfra, PostHog; Effect v4, TanStack Start, `@base-ui/react`, Tailwind, `es-toolkit`, `uuid` v7, `vp check` (Ultracite), Turborepo, 1Password/`dotenvx`.
- **AWS:** ECS Express Mode via `rain pkg`, S3 + lifecycle, S3 Vectors, Bedrock on S3, EventBridge + SQS + Pipes, Step Functions Standard → SNS, Secrets Manager; SDK v3 aggregated clients, Effect `effect/http-api`, `vp check`, Turborepo.
