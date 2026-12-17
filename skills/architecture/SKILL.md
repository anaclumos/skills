---
name: architecture
description: Simplifying designs, scope, stack, vendors, managed services, storage, webhooks, dependencies, monorepo builds.
---

# Architecture

- Customer-facing work first. What breaks if we remove this step? Search PRs, issues and `master` for reuse. Before adding a workaround, consider which design choice made it necessary.
- For agent handoffs, prefer Markdown over a new CLI or generator. Write the exact instruction the next agent can follow, including where its authority ends.
- Pareto principle: cover the 80% of common use cases that take 20% of effort/LOC; cut the 80% of custom wiring for the last 20%.
- OOTB-maxxing (out-of-the-box): exhaust built-in features of libraries, frameworks, paid services, and SaaS first (bindings, search, flow control, auth/orgs, billing portals, observability, lifecycle rules). Vendor UI and consoles as-is. No custom ops panels.
- Frontier-maxxing: ruthlessly drop older version and OS support when newer releases win on Pareto or OOTB. Bump libraries to latest when native features replace custom code; raise OS floors when a newer SDK solves the problem directly.
- One managed product per job.
- No retry loops, errors masked as 200, dead-letter tables, backup providers, shadow queues or fallback caches around paid services.
- Omit defaults and redundant config. Adapt to the tool. Never wrap or fork.
- Zero self-hosted prod infra (DB, queue, cache, scheduler, proxy, poller, lease). Exceptions: local test harnesses, product compute.
- Pass storage URIs or presigned URLs; never proxy media through compute. Lifecycle-expire scratch prefixes.
- Webhooks/queues at-least-once, unordered: check live source before mutating derived records. Control-plane state in platform resources. IDs UUIDv7.
- Routes/OpenAPI/MCP from one schema. Wire contracts additive. Delete dead code. Scale only when usage demands it.
- Refactor audits → batched issues unless told to execute.
- Deps: official, maintained, unpatched, zero high/critical advisories. One monorepo task runner, SHA-pinned Actions, scoped secret envs.

## Stacks

- **Cloudflare:** `cloudflare.config.ts` + `@cloudflare/vite-plugin`, `cf deploy`, bindings (Hyperdrive, SQLite DO, Containers, Images, Email, Logpush/OTel), B2/R2, `turbopuffer`, PlanetScale Postgres + Drizzle, ClickHouse Cloud, Inngest, Upstash, Clerk, Stripe, OpenRouter, DeepInfra, PostHog; Effect v4, TanStack Start, `@base-ui/react`, Tailwind, `es-toolkit`, `uuid` v7, `vp check` (Ultracite), Turborepo, 1Password/`dotenvx`.
- **AWS:** ECS Express Mode via `rain pkg`, S3 + lifecycle, S3 Vectors, Bedrock on S3, EventBridge + SQS + Pipes, Step Functions Standard → SNS, Secrets Manager; SDK v3 aggregated clients, Effect `effect/http-api`, `vp check`, Turborepo.
