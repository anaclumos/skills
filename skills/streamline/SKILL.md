---
name: streamline
description: Auditing and compacting skills, rules, hooks, agent settings; distilling transcripts; resolving rule conflicts.
---

# Streamline

- Trace the first wrong turn in raw prompts and outputs. Fix the cause before adding a rule. Keep one-off requests local.
- Cut what a capable agent already knows and what defaults, code, types or lints enforce.
- Declarative gates for formatting, immutability, nullability (`Option`/`null`; no `undefined`/`?.`/`??`/defaults/ternaries), imports, zero comments, inferred returns, workflow security, SQL safety → `vp check` (Ultracite), `tsc`, `zizmor`, `squawk`, behavioral tests. Never regex scripts, global opt-outs, per-file exceptions.
- Replay the failure and a case that should stay unchanged. Keep prose only if it beats a shorter version (isolated replicates, leak audit, blinded cross-company judge). Use synthetic data for private cases sent outside.
- One home per rule. No copies, dates, backups; delete or archive superseded rule copies immediately and reconcile cross-doc contradictions (word limits, sign-offs, ask classes). Only canonical governance binds.
- Repeated failure or owner correction → blameless postmortem closed by lint, gate, default, or setting. Never prose alone.
- Split portable craft from private facts (hosts, accounts, credentials, rulings). Conflicts: owner's latest words > standing rules > live behavior.
- Strict YAML frontmatter, `description` ≤512 chars. Caveman notation; keep symbols, commands, numbers, code blocks, copy templates. Byte budgets: cut obvious rules, then least-opened files.
- Hooks only for deterministic invariants checkable from tool-call fields. Probe each hook; never register missing script.
