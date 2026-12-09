---
name: craft
description: Writing or refactoring code. SDK use, server-side logic, structured builders, derived types, short code, error handling.
---

# Craft

- Native bindings > official SDK (native paginators, `Array.fromAsync`) > scrubbed HTTP client.
- Domain logic on server; CLI, routes, UI, SDK, MCP only pass through and render.
- Structured builders only (`URL`, `URLSearchParams`, `path`, typed query builders, JSX). Never raw SQL, shell strings, `eval`/`new Function`, HTML strings.
- Legacy repo patterns = debt, not templates.
- Types from schemas, library exports, generated types, `typeof`. No `*Like` mirrors, shadow types, copied vendor schemas, edited generated output.
- Persistence schemas decoupled from runtime schemas; decode at boundaries. Regions/models/tiers from typed config; pricing from vendor.
- Fewest lines, branches, indirection. No forwarding helpers or wrappers.
- Never catch unexpected errors; crash. Handle only contract outcomes by SDK error class or Effect tagged errors (never throw in Effect).
