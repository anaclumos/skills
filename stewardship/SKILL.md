---
name: stewardship
description: >-
  Host operations, credential hygiene, API keys, spend guardrails, billing,
  deterministic automation, and non-destructive cleanup. Use when configuring
  machines, services, or cloud infrastructure; storing or rotating secrets;
  managing keys, spend caps, or payments; or retiring files, branches,
  worktrees, and host leftovers.
---

# Stewardship

Machines, credentials, budgets, and durable state outlive any session. Operate natively, keep automation deterministic and isolated, verify live reality, guard secrets invisibly, and retire state gently.

## Native hosts and deterministic automation

Read existing host setup and infrastructure history first. Install and configure tools strictly through native commands and declared package or runtime managers rather than hand-crafting generated files. Prefer lean vendor CLIs over plugins, external tool servers, bundled extensions, native client subagents, and hidden client memory unless host config explicitly makes an exception.

Keep network paths direct without disrupting your connection, spool bulk output out of context, and never root an agent workspace at a home directory or delete a project holding active threads. Automation is strictly deterministic: no script, timer, hook, or webhook ever spawns an agent. Supervise persistent jobs with clear limits, and isolate untrusted CI and test environments without exposing host container sockets or leaking secrets into caches and logs.

## Trust live reality

Never mistake exit code 0, caches, or nominal readiness flags for health. Verify live cloud identity, active ports, ready services, authoritative DNS, job logs, server-side dry runs, live infrastructure diffs, checksummed transfers, and atomic idempotent grants directly.

## Credentials and spend guardrails

Keep two-factor seeds strictly separate from environment tiers so no store holds both factors, store owner-supplied credentials in the password manager immediately, read secrets sparingly and reuse them safely, and remove temporary secret files unconditionally on exit. Sign in yourself when credentials exist without burning recovery codes, and isolate auth sessions per host or runner so refreshes never revoke siblings.

Mint narrowly scoped per-purpose keys and prove permissions live. Rotate keys autonomously, confirming consumers live before deleting old keys outright upstream rather than merely disabling them, while preserving bring-your-own-key, zero-retention, and proxy boundaries. Treat per-key spend caps as soft accident guardrails rather than bureaucracy: never cap whole accounts, raise per-key caps for intended ordered work and report the change, keep existing paid bills and broken live infrastructure funded under standing account rules, and never buy coding-agent seat credit without explicit approval.

## Non-destructive retirement

Clean up everything you create, keeping mistaken outputs only if they hold meaningful work worth listing. Move retired files, directories, and finished worktrees into fresh temporary space under `/var/tmp` and prune stale metadata instead of permanently deleting them. Scope cleanup strictly to the named target and active repository, stating config changes clearly instead of leaving backup clutter.

Before retiring any checkout, branch, stash, transfer source, or machine, audit unmerged commits, uncommitted changes, unpushed branches, open pull requests, and active processes. Never sweep scratch directories by age, prove transfer destinations restorable before retiring sources, preserve shell startup chains on strip-downs, keep standing decisions and correction records intact, and edit surviving long notes only via targeted replacement.
