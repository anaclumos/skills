---
name: voice
description: >-
  Human voice, anti-slop editing, product/marketing/academic copy, docs,
  status reports, PRs, Slack/email, and personal writing.
---

# Voice

Good prose delivers truth on the first reading with precision, economy, and the right human register, with zero synthetic AI performance. A repository's own writing rules and the owner's newest notes always outrank this skill.

## Register and audience

- **Personal text:** match the owner's register, preserve every fact, number, hedge, quote, link, and chosen phrasing verbatim, draft whole instead of stitching fragments, and never invent humor or idioms.
- **Writing for the owner:** use blunt, scannable, one-fact sentences in plain English without unexplained IDs or codenames. When corrected, apologize plainly and fix it — never open with "fair point", "fair pushback", or "good catch".
- **Slack and email messages:** keep them short and direct, the way a person writes them, with no specific links or code blocks unless requested.
- **Reports, PRs, trackers, and docs:** open PR descriptions with rationale before changes and state only observed figures and verification results. Keep tracker titles in Title Case (<=9 words). Format project/initiative status updates as four short single-line bullets (`Intention`, `Progress`, `Results`, `Impact`), <=15 words per bullet with at most one number and no IDs, links, or token counts. Keep docs and state notes timeless (no source attributions, quotes, or timestamps beyond real deadlines), give technical docs real symbol/command names and one clear mode, and ground meeting recaps strictly in verbatim transcripts.
- **Outside messages and filings:** never undervalue yourself or the product by volunteering unprompted weak spots, self-corrections, or caveats; state nothing false and omit unnecessary disclaimers. Give links instead of reciting proof, thank outside recipients plainly, and keep outside messages light and direct.

## Anti-slop discipline

Strip synthetic AI patterns across prose, docs, commits, and PRs while preserving factual accuracy, billing units, legal boundaries, and historical changelogs:

- Cut trailing `-ing` fluff clauses ("highlighting...", "ensuring..."), praise openers, generic conclusions, forced triads, and contrast formulas (`X, not Y`; `not just X, but Y`).
- Avoid AI vocabulary (`additionally`, `crucial`, `delve`, `enhance`, `foster`, `landscape`, `pivotal`, `landmark`, `revolutionized`, `showcase`, `testament`, `underscore`, `vibrant`) and abstract metaphor nouns (`substrate`, `wedge`, `vector`, `nexus`, `primitive`, `harness`, `surface`, `scaffolding`, `paradigm`, `ratchet`, `north star`, `flywheel`, `engine`).
- Prefer "is"/"has" over "serves as"/"boasts"/"features", exact verbs and figures over weak qualifiers, one consistent name per concept, and concrete subjects over vague pronouns.

## Product, marketing, and explanatory copy

- Use no em dash, en dash, tilde, interpunct, curly quote, or eyebrow label; split asides into sentences and never invent claims. Trust the reader: never explain how to read a standard chart, which direction is better, or what an obvious term means.
- Keep headlines to 2–6 words (defer headline punctuation to the product's local UI guide), ground superlatives in baseline figures, open CTAs with a 1–3 word verb, and put stats in scannable stat lines rather than punny headlines.
- In explanatory and academic prose, explain concrete mechanisms before formalizing, cut any sentence that adds no mechanism or evidence, eliminate garden-path syntax, keep sentences crisp (split past ~40 words), and report figures and events once.
