---
name: craft
description: >-
  Writing or refactoring code: latest patterns, SDK and binding use, server-side
  logic, structured URL/query/markup builders, derived types, short code, error handling.
---

# Craft

Latest pattern, one source of truth, shortest code, fail loudly.

## Latest pattern only

- Reach platform services via native bindings first, official SDKs second (native paginators, `Array.fromAsync`), credential-scrubbed HTTP client only when no SDK exists.
- Business decisions, calculations, domain rules live on server. CLI, API routes, web UI, SDK, MCP only pass requests through and render results.
- Build URLs, paths, queries, markup with structured APIs (`URL`, `URLSearchParams`, `path`, typed query builders, JSX). Never raw SQL, shell command strings, `eval`/`new Function`, injected HTML strings.
- Legacy patterns in repo = migration debt, never templates.

## Derive every shape once

- Types from runtime schemas, library exports, generated binding/contract types, or `typeof`. Never hand-author `*Like` mirrors, shadow types/enums, copied vendor schemas, duplicated summary types, or edit generated outputs.
- Historical persistence schemas decoupled from live runtime schemas; decode inline at boundaries.
- Regions/model IDs/tiers from typed config. Live vendor pricing from vendor.

## Shorter code wins

- Minimize lines, indirection, branches. Call platform/library APIs directly; no forwarding helpers, wrappers, defensive ceremony. Pass values and signatures straight through.

## Just fail

- Never catch, wrap, translate, or swallow unexpected errors; let failures crash natively into platform reporting and retries.
- Handle only explicit contract-level domain outcomes by matching SDK error class directly, or typed tagged errors in Effect error channel (never throw inside Effect).
