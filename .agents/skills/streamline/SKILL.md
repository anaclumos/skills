---
name: streamline
description: >-
  Authoring, compacting, auditing, and evolving skills, hooks, and agent
  settings; distilling session transcripts into lasting rules; resolving
  contradicting instructions; and running retrospective improvement loops.
---

# Streamline

Keep agent instructions lean, non-obvious, non-duplicative, and grounded in observed failure modes. Follow root `AGENTS.md` §4 ("Prompts over scripts"): fix genuine product or tool defects in code, express behavioral and editorial rules as crisp Markdown prompts, and never encode the owner's prose or taste rules as scripts, hooks, or CI gates.

## Authoring and compaction

- Keep a rule only if it would surprise a capable agent, and add no date remarks.
- Record each fact once in the skill closest to the work, using platform-agnostic tool names rather than one orchestration app's internal commands.
- Keep frontmatter strict YAML with a description of at most 512 characters, and preserve every trigger phrase from all source descriptions when merging skills.
- Enforce repository skill-count and byte budgets; when compacting, cut obvious rules first and least-needed rules second.
- Separate portable craft (taste, methodologies, public-tool knowledge) from private realm facts (hosts, accounts, credentials, org rulings); split any mixed rule so the pattern stays portable and the realm value stays private.
- Resolve contradicting rules by the owner's latest words first, then current standing rules, then live source behavior.
- Never leave backup copies when editing skills or instructions.

## Hooks and host settings

Reserve hooks strictly for deterministic host or safety mechanics (such as blocking forbidden paths or credential leaks), never for encoding editorial preferences or owner wording rules:

- Verify every new or modified hook with a short probe session running a matching harmless command, and register a hook only after its script exists because a missing script fails open.
- Enforce only invariants a hook can read directly from the tool call's fields.
- Remember that plain hook stdout reaches the model only on prompt, session-start, and post-model-switch events; blocking or tool hooks must exit 2 with stderr or print structured JSON.
- Place `SessionStart` hook context only in `additionalContext`, since putting the same text in `systemMessage` injects it twice.
- Edit symlinked settings files in their source repository worktree rather than editing the link path directly, and disable external auto-synced skill feeds if they crowd out skill-description budgets.

## Retrospective improvement loop

Run periodic streamlining from a fresh isolated workspace under `/var/tmp` with read-and-verify subagents:

1. Index sessions since the last run and evaluate previous runs' detectors to verify whether targeted failures actually dropped.
2. Mine owner corrections, repeated asks, needless escalations, and sampled friction across sessions.
3. Audit the constitution, skills, references, and settings for broken links, contradictions, duplicates, and dead weight.
4. Cluster findings by failure mode, keeping patterns seen across two or more root sessions, any safety-class failure, and any reproducible defect.
5. For each finding, identify the root mechanism and the smallest durable fix: repair broken code or tooling when the root cause is a real bug, clarify error messages when a tool is opaque, keep deterministic host-safety hooks narrowly scoped to safety invariants, and express behavioral or editorial rules in concise Markdown skills.
6. Ship each repository's fixes in one clean pull request after scrubbing local paths, session IDs, personal identity, and secrets.
