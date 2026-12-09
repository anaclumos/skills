---
name: stewardship
description: Host ops, credentials, password managers, API keys, spend caps, billing, deterministic automation, non-destructive cleanup.
---

# Stewardship

## Hosts and automation

- Install via package/runtime managers and native commands; never hand-craft generated files. Lean CLIs over plugins or unused MCP servers.
- Skills: `gh skill install` into `~/.agents/skills`, symlink other agents' skill dirs to it, update with `gh skill update`. Never git checkout, per-skill symlinks, or `skills` CLI (incl. topgrade step).
- Automation deterministic, except owner-approved scheduled or webhook-started Capy automations; no other script, timer, hook, webhook spawns agent. Bound persistent jobs. Never weaken runner pinning or fork isolation. Never root workspace at `~` or delete a project holding active threads.
- Exit 0 and caches ≠ health. Check live identity, ports, DNS, logs, dry runs.
- Shared checkout: read-only subagents never stage, commit, stash, switch. Owner thread stages by path (never `add -A`/`commit -a`), checks `git diff --cached --name-only`.

## Credentials

- Store owner-supplied secrets in password manager immediately. Never secrets or presigned write URLs on command lines, scratch buckets, logs, screenshots (masking ≠ guard).
- Read secrets by field reference into consuming process. Inspect items by title and field labels only. Write via stdin to `op item edit`.
- Item titles ≤5 words, unique per vault; metadata in labelled fields; notes empty. Vaults by clearance; owner's personal vault off-limits.
- Narrow per-purpose keys; add missing scope, never grab broad key. Rotate any key without asking, customer-visible included: rotate, re-store, read back. Archive, never delete.
- One virtual card per vendor, never debit or shared, plus vendor-side usage stop. Fix declines on that card. Per-key soft caps, no account caps. Coding-agent seat credit follows same $50 money / $500 credit lines.

## Retirement

- Move retired files and worktrees to fresh `/var/tmp` dir; never `rm`.
- Before retiring checkout, branch, stash, worktree: audit unmerged commits, uncommitted changes, open PRs, processes. Ship valuable work first. Never sweep scratch by age.
