---
name: stewardship
description: >-
  Host ops, credentials, password managers, API keys, spend caps, billing,
  deterministic automation, and non-destructive cleanup.
---

# Stewardship

Operate natively, keep automation deterministic, verify live reality, guard secrets invisibly, and retire state non-destructively.

## Native hosts and deterministic automation

- Install and configure tools through declared package/runtime managers and native commands rather than hand-crafting generated files. Prefer lean vendor CLIs over heavy plugins or unused MCP servers. Install GitHub-hosted skills only with `gh skill install` into `~/.agents/skills`, symlink each other agent's skills dir to it, and update only with `gh skill update` — never use a git checkout, per-skill symlinks, or the `skills` CLI (including topgrade's `skills` step).
- Automation is strictly deterministic: no script, timer, hook, or webhook spawns an agent. Supervise persistent jobs with clear bounds, never weaken CI runner pinning or fork PR isolation, and never root a workspace at a home directory or delete a project holding active threads.
- Never mistake exit code 0 or caches for live health: verify live cloud identity, active ports, DNS, job logs, dry runs, and atomic idempotent grants directly.
- On a shared checkout, read-only subagents never stage, commit, stash, or switch branches; the owning thread stages by explicit file path (never `git add -A` or `git commit -a`) and inspects `git diff --cached --name-only` before committing.

## Credentials and password manager

- Store owner-supplied credentials in the password manager immediately. Never pass secrets or presigned write URLs on shell command lines, into shared scratch buckets, or into logs/transcripts/screenshots (masking is not a guard).
- Read a secret only by its named field reference straight into the consuming process; inspect items by title, field labels, and field types only, and pipe secret writes via shell stdin into `op item edit` (never live terminals or Node stdin). Keep item titles concise (<=5 words), unique per vault, with metadata in labelled fields (no Purpose or Status fields) and notes empty for the owner.
- Organize vaults by clearance level (one vault per item, owner's personal vault off-limits to agents). Mint narrowly scoped per-purpose keys — when a scoped key lacks one permission, add that scope rather than reaching for a broad live key. Rotate exposed or customer-invisible keys once the replacement is verified live; ask the owner before rotating customer-visible keys (such as SSH host keys or customer-held keys). Archive dead/rotated items rather than deleting them (archive is reversible).
- Pay each vendor on its own dedicated virtual credit card (never debit, never shared) with a vendor-side usage stop in addition to card limits; fix declines on that vendor's card rather than shifting to another vendor's card. Use per-key spend caps as soft guardrails without capping whole accounts; never buy coding-agent seat credit without explicit approval.

## Non-destructive retirement

- Move retired files, directories, and finished worktrees into fresh temporary space under `/var/tmp` and prune stale metadata instead of permanently deleting them.
- Before retiring any checkout, branch, stash, or worktree, audit unmerged commits, uncommitted changes, open PRs, and active processes. Ship valuable work before archiving a thread or worktree, and never sweep scratch directories by age.
