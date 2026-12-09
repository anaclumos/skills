---
name: streamline
description: >-
  Auditing, compacting, and evolving skills, rules, hooks, and agent settings;
  distilling transcripts and resolving rule conflicts.
---

# Streamline

Keep agent instructions lean, non-duplicative, empirically justified, and free of rules that automated tooling can enforce natively.

## Enforcement first, ablation before prose

1. **Delete restated code/types:** never describe existing exports, schemas, or active lint rules in prose.
2. **Convert mechanically enforceable rules:** express formatting, immutability, nullability (`Option`/`null`, zero `undefined`/`?.`/`??`/defaults/ternaries), imports, zero comments, inferred return types, workflow security, and SQL migration safety once in declarative repo gates (`vp check` / Ultracite presets, TypeScript compiler, `zizmor`, `squawk`) or behavioral tests — never brittle custom shell/regex scripts, global lint opt-outs, or per-file exception lists.
3. **Prove remaining prose earns its context window:** keep surviving domain or skill text only when a pre-registered blinded ablation (isolated replicates on clean snapshots, transcript leak audit, separate cross-company judge + automated probes) clears its threshold over a smaller baseline. Convert recurring failure modes into lints or tests rather than adding new prose.

## Authoring and compaction

- Keep a rule only if it would genuinely surprise a capable agent; record each fact once in its single canonical scope (inherited automatically across org, project, and repo — never copy-pasted across files), with no dates, timestamps, or backup copies. Only rules in canonical governance bind; stray chat messages do not.
- After repeated failures or owner corrections, write blameless postmortem closed by enforced lint, CI gate, default, or setting — never prose reminder alone.
- Separate portable craft from private realm facts (hosts, accounts, credentials, org rulings). Resolve contradictions by the owner's latest words first, then standing rules, then live source behavior.
- Keep frontmatter strict YAML (`description` <= 512 chars), write rule files (`AGENTS.md`, `SKILL.md`) in caveman notation (drop articles, filler verbs, and fluff; keep exact symbols, commands, numbers, and invariants; leave code blocks and human-facing copy templates intact), and enforce strict byte budgets; cut obvious rules first and least-opened files second.
- Reserve hooks strictly for deterministic host/safety invariants verifiable directly from tool-call fields; verify every hook with a short probe and never register a missing script.
