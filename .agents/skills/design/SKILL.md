---
name: design
description: >-
  Product UI, UX, interaction and game feel, information architecture, visual
  design, data displays, technical diagrams, motion, decks, reports, demos,
  videos, and ads. Use whenever shaping a screen, flow, interactive control,
  visual mockup, diagram, animation, slide deck, product demo, film, or
  outgoing visual asset.
---

# Design

Design craft is austere, honest, built strictly from the viewer's perspective, and judged only by eye and ear.

## Brand integrity

Inspect the repository's design system, tokens, components, design files, media pipeline, and history before changing any screen or asset; ask for unrecorded brand facts instead of inventing them. Keep palettes clean with zero unbranded neon-green leaks, represent external tools and platforms with real official SVG marks rendered legibly across light and dark modes in line with recorded brand terms, deliver crisp high-res finals to designated shared storage with zero unapproved public posting, and keep commercial UI kit sources in private repositories.

## Austere UX

Design from the human's point of view, rethinking flows instead of porting clutter. Ask nothing the platform already knows, make defaults work untouched, and focus each view on one unmistakable primary action.

- **Progressive disclosure.** Keep the primary 80% to 90% task complete on first view with working defaults, and reveal secondary options and detail only on explicit user intent. Cap nesting at two or three levels so controls never force users to hunt through nested menus, keep disclosure triggers discoverable with reversible and URL-addressable state where navigational, and never hide required inputs, validation errors, costs, or destructive consequences behind collapsed sections or hover-only reveals.
- **Information scent.** Give every link, tab, button, menu item, and disclosure trigger concrete domain nouns and front-loaded action verbs that predict what sits behind it, instead of vague labels such as "More", "Details", "Advanced", or bare unlabeled icons. Add lightweight decision-changing cues (counts, status, freshness, match excerpts) without decorative chrome, match destination headings and vocabulary to the trigger label so users never hit bait-and-switch wording, and explain empty, disabled, or restricted trails with the next valid path.
- **Graceful degradation.** Isolate optional widgets, enrichments, and browser capabilities (WebGL, motion, clipboard, rich editors, offline sync) behind independent boundaries so a missing capability or failed secondary panel never blocks reading, navigation, or primary submission. Keep a usable baseline across keyboard, touch, reduced motion, narrow viewports, and slow networks, and render failed reads honestly as unavailable with a recovery path instead of empty data, synthetic placeholders, or silent fallback to stale shadow state.

Keep raw identifiers, CLI flags, SDK fields, HTTP codes, internal keys, syntax strings, and jargon off every screen, using consistent product vocabulary, standard unit spellings, plain device-neutral words, and specific verb labels. Prevent mistakes early; show unavoidable errors beside their cause with user input intact, stating what happened and the next step without codes, blame, or apologies. Leave no dead ends across empty, loading, disabled, or failed states, never hide required context behind hover-only tooltips or inert controls unreachable on touch or keyboard, prefer undo over confirmations except uncommon irreversible destruction, keep catalogs calm and dashboards glanceable, and show only figures that change interpretation.

## Interaction feel and responsiveness

Shape timing, physical feedback, and state transitions so controls feel immediate, legible, and forgiving without adding latency or visual fatigue.

- **Coyote time.** Grant brief forgiveness windows after a state or spatial boundary closes so human intent beats frame-perfect timing: 80 to 150 ms after leaving a ledge or active state in games and direct-manipulation canvases (paired with brief input buffering for slightly early presses), and 100 to 300 ms exit grace, safe pointer corridors, or drag hysteresis on hover menus, submenus, tooltips, and drop targets in product UI. Consume each grace window at most once per boundary exit, cancel it immediately on a new explicit action, and never stretch it into sluggishness or use it to hide broken hitboxes, layout shift, or delayed state updates.
- **Hitstop.** Pause the reacting subject briefly (30 to 100 ms, roughly 2 to 6 frames at 60 fps, scaled to weight) at decisive moments of contact or completion, such as heavy game hits, snap-to-detent locks, or payment confirmation beats, so the eye registers impact before motion continues. Buffer user input during the pause, keep audio or subtle micro-feedback alive, never freeze shared multiplayer clocks, skip hitstop on light or rapid repetitive interactions (typing, list clicks, hover), and omit it under `prefers-reduced-motion`.
- **Impact frame.** Reserve 1 to 3 frames (16 to 50 ms) of stark localized contrast, silhouette, or crisp state-change flash at the exact contact or mutation point to make major outcomes unmistakable, such as decisive hits, newly inserted rows, clipboard copy confirmation, or shortcut activation. Keep impact frames rare and localized so contrast remains sharp, avoid layout shift, obey WCAG photosensitive limits (never strobe, flash large areas, or exceed three flashes per second), and replace flashes with an instant clean state change under `prefers-reduced-motion`.
- **Perceived latency.** Acknowledge direct input within 100 ms (ideally on the next frame) through press states, local echo, or prefetch on clear intent, and keep interactive flows under the 400 ms Doherty threshold wherever possible. Delay spinners and skeletons by 150 to 300 ms so fast responses never flash loading chrome; once shown, preserve skeleton parity, stream incremental or above-the-fold content early, and provide real progress, cancellation, or background handoff past 1 to 10 seconds. Never fake asymptotic progress bars that stall near completion, and never pad fast operations with slow entrance animations that add latency.
- **Optimistic UI.** Update local state immediately only for high-probability, low-risk, reversible actions (toggles, likes, comments, reorders, drafts, archive); never show optimistic success for financial, security, permission, inventory, or irreversible mutations, which require an honest pending state. Mint stable client IDs (UUIDv7) and idempotency keys to prevent duplicate records or key flicker on confirmation, show subtle sync state only when durability matters (and warn before unload if unconfirmed writes remain), roll back cleanly on failure with inline error guidance and user input intact, and reconcile out-of-order responses against authoritative server versions so stale replies never overwrite newer local edits.

## Hierarchy without chrome

Earn hierarchy through spacing, typography, contrast, and alignment, never decoration. Ban eyebrows and kickers above headlines, section captions, decorative chips and pills, live dots, monospace in prose UI, hairline row dividers, tables inside cards, colored card stripes, generic sparkle avatars, and heavy drop shadows. Let whitespace, subtle row striping, quiet framing, generous line height, verified embedded brand typography, accessible contrast and targets, keyboard focus outlines, skeleton parity, real visual alignment over synthetic pixel rules, and URL-addressable state carry the screen. Keep browser bundles lean by using native platform formatting and lazy boundaries instead of shipping server modules or heavy static lookup tables to clients.

Draw technical diagrams as crisp light-mode engineering plates from real mechanisms and numbers (clean ink, hatching over gray fills, flat solids, restrained meaningful accents). Keep motion calm and informative, revealing withheld detail on hover, resting cleanly as a complete still under reduced motion, and avoiding layout jitter.

## Creative ownership on decks, demos, and films

Once commissioned, deliver one cohesive pass without asking for mid-way approvals, escalating only missing product capabilities, legal clearance, public release, or impossible quality constraints.

Open reports directly with substance. Keep slides sparse: one-line takeaway titles, large legible brand font that cuts words rather than shrinking, charts over vanity cards, speaker notes, honest caveats and published vendor figures, and zero filler such as subtitles, reading guides, citations, or self-referential proof.

Build external video and live demos at native high resolution and smooth frame rates from real captures. Write scripts under `voice` for a fresh viewer, showing how their work changes and cutting every visual that does not earn its place, with tight voice-to-action sync and no defensive caveats. Lock motion films to one steady musical pulse with real studio music mixed cleanly below natural voice, scarce on-screen words, flat graphics with scrims, zero infrastructure jargon, concrete pain-to-payoff storytelling, and full clean rebuilds whenever rhythm changes. Make live-action ads look and sound like real commercials with natural light, grounded camera work, authentic voices, truthful product output, and strict respect for likeness and IP, borrowing only rhythm and energy from references.

## Judge by eye and ear

Mock up in the host's design tool rather than chat sketches, preview options before coding, and verify changed screens with live before-and-after captures across viewports, color modes, loading skeletons, keyboard navigation, and zoom before merging, never treating pending CI jobs or synthetic CSS checks as visual proof. Judge every deck, image, and video strictly by what a human sees and hears (never exit status) across visual defects, banned words, palette leaks, loudness, beat alignment, captions, and spoken naturalness, keeping capture rigs, takes, and builds intact until final approval.
