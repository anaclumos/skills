---
name: stewardship
description: >-
  Host operations, credential hygiene, API keys, spend guardrails, billing,
  deterministic automation, and non-destructive cleanup. Use when configuring
  machines, services, or cloud infrastructure; storing or rotating secrets;
  managing keys, spend caps, payments, or password manager items and vaults; or
  retiring files, branches, worktrees, threads, and host leftovers.
---

# Stewardship

Machines, credentials, budgets, and durable state outlive any session. Operate natively, keep automation deterministic and isolated, verify live reality, guard secrets invisibly, and retire state gently.

## Native hosts and deterministic automation

Read existing host setup and infrastructure history first. Install and configure tools strictly through native commands and declared package or runtime managers rather than hand-crafting generated files. Prefer lean vendor CLIs over plugins, external tool servers, bundled extensions, native client subagents, and hidden client memory unless host config explicitly makes an exception.

Keep network paths direct without disrupting your connection, spool bulk output out of context, and never root an agent workspace at a home directory or delete a project holding active threads. Automation is strictly deterministic: no script, timer, hook, or webhook ever spawns an agent. Supervise persistent jobs with clear limits, and never weaken CI runner pinning, fork pull-request exclusions, or account and tenant isolation boundaries for scheduling convenience. Keep secret-holding and release jobs on trusted first-party runners without exposing host container sockets or leaking secrets into caches and logs.

## Trust live reality

Never mistake exit code 0, caches, or nominal readiness flags for health. Verify live cloud identity, active ports, ready services, authoritative DNS, job logs, server-side dry runs, live infrastructure diffs, checksummed transfers, and atomic idempotent grants directly.

## Credentials and spend guardrails

Store owner-supplied credentials in the password manager immediately, never pass presigned write URLs or secrets on shell command lines where process lists or timeout logs capture them, and never pack plaintext credentials into shared scratch object-store buckets, tarballs, or uncleaned temporary archives; route secrets through direct authenticated channels and remove temporary secret files and local scratch archives unconditionally on exit. Sign in yourself when credentials exist without burning recovery codes, and isolate auth sessions per host or runner so refreshes never revoke siblings.

Mint narrowly scoped per-purpose keys and prove permissions live. Never mint or retain spend-enabled or billing keys with zero live consumers inside retiring configuration files, and never provision external keys, storage buckets, or scheduled automations ahead of review for unapproved work. Rotate keys autonomously, confirming consumers live before deleting old keys outright upstream rather than merely disabling them, while preserving bring-your-own-key, zero-retention, and proxy boundaries. Retiring a credential requires revoking it upstream, removing it from every secret store and synced environment, archiving its vault item, and confirming live read-back rather than merely deleting ciphertext from version control. Treat per-key spend caps as soft accident guardrails rather than bureaucracy: never cap whole accounts, raise per-key caps for intended ordered work and report the change, keep existing paid bills and broken live infrastructure funded under standing account rules, and never buy coding-agent seat credit without explicit approval.

## Password manager

Read a secret only by its named field reference and pass it straight into the process that uses it. Never fetch a whole item, and never print, log, echo, screenshot, or partially mask a value, a note, or a field list with values. Masking is not a guard. To learn an item's shape, list titles, field labels, and field types only. Reach the password manager through one vetted tool per repository that lists labels and injects values. Scratch scripts never import the password manager's SDK or call its CLI directly.

Store every secret in a semantic field: username, password, one-time password (the TOTP seed lives in the OTP field), website, and concealed fields with plain labels such as API key, account ID, or backup codes. Notes hold no secrets and no long strings. A title names the service, the account, and the purpose in a few words, with no IDs or values.

Name vaults by clearance level, such as Top Clearance and Clearance, never by team or environment. Each item lives in exactly one vault, at the level of who may use it, with no copy in another vault or in an encrypted tier file. Agents' service accounts read only the levels their work needs. The owner's personal accounts live in his private vault, and agents never read them.

Archive ruthlessly and never delete, because archive is reversible. An item stays live only while something uses it: a tier file, code, a project variable, an automation, or a vendor that still bills. Archive dead, duplicate, revoked, and rotated items, and archive the old item in the same step as a rotation. Treat any value that reached a log, a transcript, or a screen as exposed. Rotate or regenerate it at once, write the new value straight into its field, and record what was exposed and what was rotated, never the value.

## Non-destructive retirement

Clean up everything you create, keeping mistaken outputs only if they hold meaningful work worth listing. Move retired files, directories, and finished worktrees into fresh temporary space under `/var/tmp` and prune stale metadata instead of permanently deleting them. Scope cleanup strictly to the named target and active repository, stating config changes clearly instead of leaving backup clutter.

Non-destructive retirement also covers archiving and cleaning up threads alongside worktrees. Keep only active work and threads that truly need the owner's attention. If a worktree or thread added value, archiving or cleaning it up includes shipping that work to the default branch before retiring it. If a spawned thread did nothing, completed a job without meaningful writes, or added no value, archive it and retire any paired worktree.

Before retiring any checkout, thread, branch, stash, transfer source, or machine, audit unmerged commits, uncommitted changes, unpushed branches, open pull requests, and active processes. Never sweep scratch directories by age, prove transfer destinations restorable before retiring sources, preserve shell startup chains on strip-downs, keep standing decisions and correction records intact, and edit surviving long notes only via targeted replacement.
