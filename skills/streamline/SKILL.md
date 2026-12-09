---
name: streamline
description: Auditing and compacting skills, rules, hooks, agent settings; distilling transcripts; resolving rule conflicts.
---

# Streamline

1. Delete prose restating code, types, or active lints.
2. Move enforceable rules into declarative gates: formatting, immutability, nullability (`Option`/`null`; no `undefined`/`?.`/`??`/defaults/ternaries), imports, zero comments, inferred returns, workflow security, SQL safety → `vp check` (Ultracite), `tsc`, `zizmor`, `squawk`, behavioral tests. Never regex scripts, global opt-outs, per-file exceptions.
3. Keep remaining prose only if blinded ablation (isolated replicates, leak audit, cross-company judge) beats smaller baseline.

- Keep rule only if it surprises capable agent. One fact, one canonical scope; no copies, dates, backups. Only canonical governance binds.
- Repeated failure or owner correction → blameless postmortem closed by lint, gate, default, or setting. Never prose alone.
- Split portable craft from private facts (hosts, accounts, credentials, rulings). Conflicts: owner's latest words > standing rules > live behavior.
- Strict YAML frontmatter, `description` ≤512 chars. Caveman notation; keep symbols, commands, numbers, code blocks, copy templates. Byte budgets: cut obvious rules, then least-opened files.
- Hooks only for deterministic invariants checkable from tool-call fields. Probe each hook; never register missing script.
