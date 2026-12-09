---
name: architecture
description: >-
  Vendor and stack choices, managed services, paid-feature use, storage, webhooks,
  scope cuts, deletion tests, dependencies, monorepo builds, and stack defaults.
---

# Architecture

Pay one managed product per job, trust it, cut last 10%, delete before building.

## Paid stack and 90% rule

- One managed product per job covering 90%. Cut or defer hardcore edge cases; never bolt on second vendor, sidecar, or custom layer.
- Exhaust paid native features first: platform bindings, managed search/filtering, workflow flow control, auth/org management, billing portals, observability, storage lifecycle rules. Provider ships native UI (hosted pages, portals, checkout, drop-in components) → use verbatim. Vendor consoles over custom job monitors or ops panels.
- Trust paid service; never build second failover: no custom retry loops, broad catch/200-OK swallowers, dead-letter tables, backup providers, shadow queues, fallback caches.
- Platform and library defaults verbatim. Omit values default already sets, no redundant config file broader one covers; bend requirements to tool, never wrap or fork it.
- Zero self-hosted production infra: no self-hosted DB, queue, cache, scheduler, proxy, poller, lease mechanism. Only declared local test harnesses and intentional product compute runtimes sit outside managed services.

## Storage and drift

- Pass storage URIs or short-lived presigned URLs; never proxy raw media through app compute. Expire scratch prefixes via lifecycle rules.
- Webhooks and queue deliveries = at-least-once, unordered. Check live source state before mutating derived records. Control-plane state in platform resources. IDs = UUIDv7.

## Scope

- Before building anything "new": search merged/open PRs, issues, `master`; extend or fix existing first.
- First-principles direction + Deletion Test gate before code. Focus customer-facing features and fixes. Derive HTTP routes/OpenAPI/MCP from one schema contract. Evolve public wire contracts additively across independently deployed services. Delete dead code aggressively. Refactoring audits default to batched issue mode unless asked to execute.
- Skip Maserati Problems: leave issues unfixed when fix adds too much complexity for scenarios likely never happening. Take unscalable path until real usage forces fix.

## Supply chain and workspace

- Only official, maintained, unpatched deps with zero high/critical advisories.
- One monorepo task runner for builds/deploys; commit-SHA-pinned Actions; scoped secret environments.

## Stack defaults

- **Cloudflare + managed SaaS:** typed `cloudflare.config.ts` + `@cloudflare/vite-plugin`, deploy `cf deploy`; bindings (Hyperdrive, SQLite DO, Containers, Images, Email, Logpush/OTel); B2/R2 + lifecycle rules; `turbopuffer`; PlanetScale Postgres + Drizzle; ClickHouse Cloud; Inngest; Upstash; Clerk; Stripe; OpenRouter; DeepInfra; PostHog. Effect v4 + TanStack Start + `@base-ui/react` + Tailwind + `es-toolkit` + `uuid` v7 + `vp check` (Ultracite) + Turborepo + 1Password/`dotenvx`.
- **AWS-native:** ECS Express Mode packaged via `rain pkg`; S3 + lifecycle rules; S3 Vectors; Bedrock reading S3 directly; EventBridge Rules + SQS + Pipes; Step Functions Standard Workflows -> SNS; Secrets Manager. AWS SDK v3 aggregated clients + Effect `effect/http-api` + `vp check` (Ultracite) + Turborepo.
