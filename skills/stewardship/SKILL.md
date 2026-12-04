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

Read existing host setup and infrastructure history first. Install and configure tools strictly through native commands and declared package or runtime managers rather than hand-crafting generated files. On a fresh workstation, install the core lean CLIs these skills rely on via their native installers (`gh`, `bun`, `uv`, `ffmpeg`, `cap-cli`, `agent-browser`, `agent-slack`, `composio`, `@dotenvx/dotenvx`). Prefer lean vendor CLIs over plugins, external tool servers, bundled extensions, native client subagents, and hidden client memory unless host config explicitly makes an exception. Install GitHub-hosted skills only with `gh skill install` into the shared `~/.agents/skills` directory, make every other agent's skills directory a single link to it, and update only with `gh skill update`; never add a git checkout of skills, per-skill links, or the `skills` CLI (topgrade's `skills` step included), which reads the same `~/.agents/.skill-lock.json` and overwrites installs with stale copies.

Keep network paths direct without disrupting your connection, spool bulk output out of context, and never root an agent workspace at a home directory or delete a project holding active threads. Automation is strictly deterministic: no script, timer, hook, or webhook ever spawns an agent. Supervise persistent jobs with clear limits, and never weaken CI runner pinning, fork pull-request exclusions, or account and tenant isolation boundaries for scheduling convenience. Keep secret-holding and release jobs on trusted first-party runners without exposing host container sockets or leaking secrets into caches and logs.

## Trust live reality

Never mistake exit code 0, caches, or nominal readiness flags for health. Verify live cloud identity, active ports, ready services, authoritative DNS, job logs, server-side dry runs, live infrastructure diffs, checksummed transfers, and atomic idempotent grants directly.

## Read-only live audits

When asked for a read-only audit, sweep, or cost/timing report, change nothing, run no jobs, and spend or send nothing without authorization. Finish pagination or explicitly label the output partial, never report unavailable data as zero, and name each read's environment because a development read never refutes a production claim.

- **Full vendor sweeps:** Discover every vendor from repository manifests, encrypted env tiers, deploy configs, outbound hosts, billing ledgers, and mail. Audit each vendor in parallel with source citations behind every figure, reporting one row per account and anomalies costliest first.
- **Operating cost:** Prefer billed amounts, count credits once, never count a spend cap as spend, and treat paid state as unconfirmed until billing evidence proves it.
- **Ingestion accounting:** Count completed, deduplicated work from authoritative completion records (never attempts, retries, or queue entries). Report queued and running work separately and state assumptions behind any drain estimate.
- **CI timing:** Read runs from the CI provider's API rather than local estimates, split each job into wait, setup, and run at p50 and p90, identify the critical path, and state which change moves what.

Read [ops and cloud gotchas](references/ops-and-cloud.md) before configuring Linux/macOS services, containers, CI runners, cloud infrastructure, or shell automation.

## Credentials and spend guardrails

Store owner-supplied credentials in the password manager immediately. Never pass presigned write URLs or secrets on shell command lines, or pack plaintext secrets into shared scratch buckets, tarballs, or temporary archives; route them through direct authenticated channels and remove temporary secret files unconditionally on exit. Sign in yourself when credentials exist without burning recovery codes, and isolate auth sessions per host or runner so refreshes never revoke siblings.

Check whether a secret file holds a key by exit status (`grep -q '^KEY='`), never by sourcing or printing it, and delete temporary secret files in an `EXIT` trap (`set -e` skips a trailing delete). Never log raw HTTP client errors (they retain auth headers; check `!response.ok` directly), full `DrizzleQueryError` messages (they carry query parameters), or secrets inside Bun non-enumerable error properties, refused header values, or `JSON.parse` inputs.

Mint narrowly scoped per-purpose keys, prove permissions live, and never mint or retain unused spend-enabled or billing keys in retiring configs or provision external keys, buckets, or scheduled jobs before approval. Rotate keys autonomously, confirming live consumers before deleting old keys outright upstream while preserving bring-your-own-key, zero-retention, and proxy boundaries. Retire credentials by revoking upstream (deleting a platform connector or project variable does not revoke them), deleting rather than merely disabling decommissioned keys, removing them from every secret store and synced environment, archiving the vault item, and confirming live read-back. Spend only money already paid for; new spend (including coding-agent seat credit) waits for owner approval, while existing paid bills and broken live infrastructure stay funded under standing rules. Each vendor pays with its own dedicated virtual card, and any failed charge is fixed on that card. Treat per-key spend caps as soft accident guardrails: never cap whole accounts, size each per-key monthly soft cap at 42x its real daily rate rounded up (minimum 5 USD) while leaving active ordered-work raises intact, raise per-key caps for intended ordered work and report the change, and re-file any refused quota increase doubling the request each time. Read [secrets and vendor credential gotchas](references/secrets-and-vendors.md) before editing encrypted env tiers or touching vendor credentials.

## Password manager

Read a secret only by its named field reference and pass it straight into the process that uses it. Never fetch a whole item, and never print, log, echo, screenshot, or partially mask a value, a note, or a field list with values. Masking is not a guard. To learn an item's shape, list titles, field labels, and field types only. Reach the password manager through one vetted tool per repository that lists labels and injects values. Scratch scripts never import the password manager's SDK or call its CLI directly.

Keep login TOTP seeds and one-time codes exclusively in the password manager so no encrypted env tier holds both factors of a sign-in. Because service-account daily request limits are shared across all service accounts on an account across every host, read each secret at most once per task into a mode-600 file or process environment, pass `--vault <vault-id>` under service accounts (vault grants are fixed at creation), and check configs before moving items because moves mint new item IDs.

Store every secret in a semantic field: username, password, one-time password (the TOTP seed lives in the OTP field), website, and concealed fields with plain labels such as API key, account ID, or backup codes. Notes hold no secrets and no long strings. A title names the service, the account, and the purpose in a few words, with no IDs or values.

Name vaults by clearance level, such as Top Clearance and Clearance, never by team or environment. Each item lives in exactly one vault, at the level of who may use it, with no copy in another vault or in an encrypted tier file. Agents' service accounts read only the levels their work needs. The owner's personal accounts live in his private vault, and agents never read them.

Archive ruthlessly and never delete, because archive is reversible. An item stays live only while something uses it: a tier file, code, a project variable, an automation, or a vendor that still bills. Archive dead, duplicate, revoked, and rotated items, and archive the old item in the same step as a rotation. Treat any value that reached a log, a transcript, or a screen as exposed. Rotate or regenerate it at once, write the new value straight into its field, and record what was exposed and what was rotated, never the value.

## Non-destructive retirement

Clean up everything you create, keeping mistaken outputs only if they hold meaningful work worth listing. Move retired files, directories, and finished worktrees into fresh temporary space under `/var/tmp` and prune stale metadata instead of permanently deleting them. Scope cleanup strictly to the named target and active repository, stating config changes clearly instead of leaving backup clutter.

Non-destructive retirement also covers archiving and cleaning up threads alongside worktrees. Keep only active work and threads that truly need the owner's attention. If a worktree or thread added value, archiving or cleaning it up includes shipping that work to the default branch before retiring it. If a spawned thread did nothing, completed a job without meaningful writes, or added no value, archive it and retire any paired worktree.

Before retiring any checkout, thread, branch, stash, transfer source, or machine, audit unmerged commits, uncommitted changes, unpushed branches, open pull requests, and active processes. Never sweep scratch directories by age (wait until the creating PID exits), prove transfer destinations restorable before retiring sources (never rely on `git bundle verify` alone because it can accept truncated bundles; compare checksums or clone and run `git fsck --full --strict`), distill lasting lessons from transcripts into skills before retiring them, push all branches with a concise clone-and-resume handoff prompt before retiring a machine, preserve shell startup chains on strip-downs, keep standing decisions and correction records intact, and edit surviving long notes only via targeted replacement.
