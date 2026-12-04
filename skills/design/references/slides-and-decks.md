# Slide Decks, Written Reports, and Technical Diagrams Reference

Design grammar, neutral fallback look-and-feel tokens, layout taxonomy, data-visualization standards, and verification gates for austere HTML/PDF/PPTX decks, reports, and engineering diagrams. Always inspect and use the project's documented brand tokens first; use the neutral fallback tokens below only when a project records none, and ask about any unrecorded brand requirement before inventing one.

## 1. Deck and report philosophy

### Substance first

- **Open directly with the first section.** Written reports start immediately with their first section rather than an invented `Summary (TL;DR)` callout or meta banner.
- **Structure multi-part details cleanly.** Use short nested lists instead of multi-clause run-on sentences.
- **One place per fact.** State each figure or claim once on the slide that owns it; reference it by slide number elsewhere rather than repeating it.
- **One claim per slide.** If a slide needs a full paragraph to explain, split it into two slides. Cap bullet lists at three or four concise items.

### Titles and zero filler

- **One-line takeaway titles.** Every content slide title states the conclusion in one line (roughly twelve words or fewer), carrying the decisive number when one exists. Reserve plain labels for cover, section divider, and closing slides.
- **Nothing above the title.** Place no eyebrow, kicker, category pill, or running tagline above the slide title.
- **Ban deck filler.** A deck holds no subtitle line (on cover or content slides), reading guide, presenter reassurance, pull quote, or statement of the obvious (such as noting that a job finished without error).
- **No source footers or self-referential proof.** A deck is the primary record others cite, so omit citation footers on slides. Never offer the team's own product, demo video, internal write-ups, or tickets as evidence for a claim.

### Big type and sparse prose

- **Keep the font large.** Cut words or split the slide; never shrink headline or body type to squeeze more copy into a frame.
- **Clean editorial punctuation.** Avoid quotation marks, colons, parentheses, em dashes, middots, semicolons, tildes, emoji, and spaced hyphens in visible slide copy. Allow exceptions only for apostrophes in contractions, numeric ranges, and actual code or terminal snippets.
- **Charts first, number cards second.** Show quantitative evidence as a chart by default. Use a large number card only where a chart adds nothing.

### Speaker notes and honest evidence

- **Speaker notes on every slide.** Give every slide hidden speaker notes shown only in presenter view (never on the slide canvas or exported PDF). Move methodology caveats, test parameters, and transition cues into the notes, bolding the one or two must-say sentences per slide.
- **Verified integrations only.** Show only clients and integrations verified to authenticate and work out of the box today. Never fabricate screenshots for unbuilt auth flows (such as mocking an OAuth-only connector when the endpoint takes a static API key); note unbuilt auth honestly in one line.
- **Published vendor rate cards only.** Ground every competitor or cost comparison in official published vendor pricing at explicit workload scales and dates, marking non-public vendors `Unpublished` rather than citing third-party review estimates. Never invent figures, quotes, logos, or customer marks.

## 2. Neutral fallback visual system and look-and-feel

These values define a flat, warm-neutral editorial look-and-feel used as a neutral fallback whenever a project does not specify its own brand palette. Slide typography and table scales below apply specifically to decks and engineering plates (product web UI follows the `1.5` line-height floor, `3%` striping, and zero hairline row dividers in `design/SKILL.md` and `ui-craft.md`).

### Canvas geometry

Build slides on a fixed `16:9` canvas rendered at `2x` device pixel ratio for crisp raster exports:

| Coordinate system | Canvas | Side margin | Content width | Body zone | Common use |
| --- | --- | --- | --- | --- | --- |
| **High-res presentation** | `1920 x 1080` | `60px` | `1800px` | Below title at `y = 326`, height `714px` | Full-bleed executive and marketing decks, PDF export, diagram specs |
| **Compact editorial** | `1280 x 720` | `58px` | `1164px` | `y = 124`, height `560px` (below a `1px` rule at `y = 104`) | Technical reviews, dense benchmark tables, interactive HTML decks |

- **Written reports:** Centered single column, `800px` max width, section cards with `24px` radius and `32px` padding, with an optional dark charcoal hero block (`48px` padding, no decorative accent bar).
- **Social and thumbnail images:** Author at exact final dimensions without shrinking type (`1200 x 630` OG/social card with `60px` margins, `1080 x 1080` square, `1280 x 720` video thumbnail with a two-line headline cap). Export external platform images at `2x` recommended size up to the platform cap.

### Neutral light and dark surface hierarchy

Never use pure `#FFFFFF` as a page ground. Reserve white strictly for elevated panels sitting on top of the warm off-white page ground.

| Role | Neutral fallback hex | Usage |
| --- | --- | --- |
| **Light page canvas** | `#F6F5F2` | Default slide and report ground; also primary ink on dark slides |
| **Elevated panel** | `#FFFFFF` | Elevated cards, stat tiles, clean white chart grounds, UI frames |
| **Neutral card** | `#ECEAE6` | Recessed cards, KPI tiles, image slots, diagram groups |
| **Heavy framing card** | `#DCDAD5` | Structural containers and chart gridlines |
| **Media placeholder** | `#E8E6E1` | Unfilled portrait or photo frames |
| **Dark slide ground** | `#18181B` | Dark thesis slides, section dividers, dark report hero blocks, presenter view |
| **Primary ink** | `#18181B` | Headlines, body text, strong rules, diagram strokes |
| **Secondary ink** | `#52525B` | Lead sentences, captions, card descriptions |
| **Muted ink** | `#71717A` | Axis tick labels, table headers, page numbers, bullet markers, slide refs |
| **Section rule** | `#D4D4D8` | `1px` horizontal rules between header and body, neutral chart baselines |
| **Table row rule (decks only)** | `#E4E4E7` | Subtle horizontal table row dividers inside slide comparison tables |

### Palette discipline and zero neon leaks

- **Restrained functional accent.** Use the project's documented brand accent (or neutral fallback cobalt `#2563EB` for primary chart fills paired with soft tint `#DBEAFE` for a winning card or table row, plus warm amber `#D97706` for a highlighted anomaly or focal bar). Spend accent color sparingly so the eye lands immediately on the single takeaway.
- **Never use bright accent green for text, bullets, or dividers.** Bright green fails contrast on light grounds. Allow green text only as dark accessible status ink (`#15803D` on `#DCFCE7` fill) for positive deltas.
- **Falling metrics are never green.** Keep directional semantics strict: positive (`#15803D` on `#DCFCE7`), negative (`#B91C1C` on `#FEE2E2`), warning (`#A16207` on `#FEF3C7`).
- **Zero unbranded neon green.** Ban raw neon green (`#00FF00`, `#0A8F0A`) in CSS, SVGs, diagrams, and embedded screenshot crops. Recolor any legacy green highlight stroke in captures into the project's accent token. When inspecting rendered slide PNGs, flag pixels in the bright neon band (`G >= 210, R <= 70, B <= 70`) or the `#0A8F0A` band (`G in [135, 155], R <= 20, B <= 20`), verifying against both an approved accent slide (must pass) and known-failing `#00FF00`/`#0A8F0A` frames (must fail).
- **Gradients are surfaces only.** Never draw a gradient as a thin border, divider rule, underline, or accent bar. Define a flat solid fallback token for editable exports and 8-bit video where gradients band.
- **Emphasis without rainbow tints.** Emphasize words in prose with bold weight (`700`) in primary ink, never random colored spans. A soft bottom highlight wash (`#DBEAFE` or the project's soft accent tint across the lower third of one hero figure) is acceptable for a single decisive metric.

### Typography and CJK / Korean rules

Use one clean geometric or neo-grotesque sans-serif in two weights only (`400` Regular and `700` Bold). Apply `font-variant-numeric: tabular-nums` on every number, table cell, axis label, page counter, and timer.

| Role | `1920 x 1080` scale | `1280 x 720` scale | Tracking and style |
| --- | --- | --- | --- |
| **Cover / Jumbo** | `90px / 110px` | `112px / 1.0` | `-0.02em` to `-0.03em`, weight `400` or `700` |
| **Big stat** | `64px / 72px` | `52px-80px / 1.05-1.15` | `-0.02em`, `tabular-nums`, `white-space: nowrap` |
| **Slide title** | `56px / 64px` | `48px / 1.15` | `-0.02em`, single-line takeaway |
| **Lead / Sub-hero** | `32px / 40px` | `22px-24px / 1.5` | Secondary ink (`#52525B`), `text-wrap: balance` |
| **Card heading** | `24px / 32px` | `26px-30px / 1.25-1.3` | `-0.01em`, weight `700` |
| **Body / Table cell** | `16px-20px / 24px-28px` | `18px-22px / 1.4-1.5` | Primary or secondary ink, `text-wrap: pretty` |
| **Metadata / Table header** | `12px-16px / 20px-24px` | `14px-17px` | Muted ink (`#71717A`); uppercase (`+0.02em`) only on deck section labels |

- **Portable open font stacks:**
  - **English (universal and editable exports):** `'Inter', 'Noto Sans', Helvetica, Arial, sans-serif`. Never bundle proprietary or licensed font files into editable exports, zips, or external hand-offs.
  - **Korean (HTML and PDF):** `'Pretendard Variable', 'Inter', 'Noto Sans', sans-serif`, shipping `PretendardVariable.woff2` (SIL OFL) locally via `@font-face` or base64 data URI for identical offline and headless-PDF rendering.
  - **Korean (editable PowerPoint and Google Slides):** `'Noto Sans KR', 'Inter', sans-serif`.
- **Korean and CJK typesetting:** Set `lang="ko"`, apply `word-break: keep-all; overflow-wrap: break-word;` globally to prevent mid-word Hangul breaks and orphaned syllables, and write Korean decks in natural `해요체` with concrete everyday verbs.
- **No monospace in prose UI.** Reserve monospace (`ui-monospace, Menlo, Consolas, monospace`, `0.86em`) strictly for code blocks, routes, CLI commands, and terminal captures.

### Logo and zero-chrome rules

- **Real vector SVGs only.** Embed official vector SVG marks verbatim for external tools, platforms, and brand marks; never redraw or edit logo path data. Place at most one brand mark per slide or report header (dark on light, white on dark).
- **Zero heavy drop shadows.** Separate panels by tint (`#F6F5F2` vs `#ECEAE6` vs `#FFFFFF`), using at most a whisper-thin hairline lift (`0 0 0 0.5px rgba(0,0,0,0.06), 0 1px 2px rgba(0,0,0,0.06)`) on floating white UI frames or diagram nodes.
- **Quiet bullets.** Use muted circular markers (`7px` `#71717A`), never colored symbols, decorative pills, vertical table borders, or tables nested inside cards.

## 3. Slide layout taxonomy

Name layouts by structure and purpose in kebab-case, never by slide number. Never repeat the same layout three times in a row, and never bend a layout to hold content it was not designed for.

| Layout | Purpose | Composition | Density cap |
| --- | --- | --- | --- |
| **`cover`** | Opening slide | Display title (`90-112px`), bottom divider rule with presenter and event/date, brand mark over `#ECEAE6` or cover artwork (no subtitle line) | 1 title, 1 metadata bar |
| **`statement` / `agenda`** | Dark thesis or light roadmap | Dark charcoal `#18181B` ground with oversized light headline and optional 3-up media panels; or light numbered circle steps (`1..4`) with cross-referenced slide numbers (`{{ref:id}}`). Omit agendas on short decks | 1 thesis or 3-4 steps max |
| **`two-column`** | Comparing two states or pairing narrative with evidence | Equal `1fr 1fr` split (`20-64px` gap) or asymmetric narrative-left + visual/table-right. For before/after architecture, stack two horizontal lanes: muted/dashed "Old way" above solid/highlighted "New way" | 2 cards or 2 lanes max; 3-4 bullets per side |
| **`image-wide` / `image-side`** | One real product screen, photo, or diagram | Wide: full-width rounded container (`#ECEAE6` or `#FFFFFF`, `56px` padding) below title. Side: title and lead on left, tall rounded frame on right. Fit with `contain` by default; never stretch; never place text over raw imagery without a dark center-weighted scrim (`0.90` center to `0.50` edge) | 1 primary visual + 1 short label |
| **`captioned-grid`** | Four parallel artifacts or verified integrations | Uniform `2x2` or `4`-column grid (`16-20px` gap), each tile pairing a crisp header with a sharp screenshot or `#18181B` terminal frame and a one-line takeaway | Exactly 4 uniform cells; 1 caption line per cell |
| **`stat-pillars-3`** | Headline figures when a chart adds nothing | 3-up or 4-up tiles (`#ECEAE6` or `#FFFFFF`, `24-38px` radius): oversized `tabular-nums` value on top, plain explanation below, nothing above the number; highlight at most one hero tile (`#DBEAFE` or project soft accent). Or three stacked horizontal bands (`Problem -> Solution -> Change`) | 3-4 metrics max; 1 highlighted tile |
| **`comparison-table`** | Multi-column comparison, benchmarks, or vendor pricing | Borderless horizontal layout: `2px solid #18181B` header underline, `1px solid #E4E4E7` row rules or subtle `3.5%` zebra striping, zero vertical lines, right-aligned `tabular-nums`, at most one winning row in soft accent tint, optional inline horizontal bars or `95%` CI whisker SVGs | 4-8 rows, 3-6 columns |
| **`stack-flow-diagram`** | Layered architecture or system boundaries | Explicit 16:9 coordinate-positioned rounded boxes on light `#F6F5F2` with `1px` charcoal connectors and open arrowheads behind nodes, paired with right-hand explanation cards | 3-5 layers or 4-8 nodes max |
| **`closing-card`** | Final synthesis or thank-you | 3-4 translucent closing pillars over closing artwork, or a calm light closing card with centered mark and one closing line | 3-4 pillars or 1 closing line |

## 4. Data visualization and technical diagrams

### Core chart principles

- **Light-mode engineering plates.** Draw charts on `#F6F5F2` (or inside a flat `#FFFFFF` / `#ECEAE6` panel) with clean `#18181B` ink, flat solid fills, and restrained accent highlights; zero 3D extrusions, drop shadows, or glossy gradients.
- **Direct labels over legends and reading guides.** Let the one-line takeaway title state the conclusion and place series names, bar values, break-even points, and threshold callouts directly on or beside the geometry instead of adding a detached legend box or bottom reading-guide filler.
- **Honest baselines and scales.** Start bar charts at zero, connect time/scale series with straight `2px` segments rather than overshooting splines, and show explicit units, workload scales, and uncertainty (`95%` CI whiskers where intervals crossing zero stay muted `#71717A` and significant shifts take the focal accent).

### Series color grammar and geometry

- **Color hierarchy:** Primary subject/winner in the project's brand accent (fallback `#2563EB` fill or `#DBEAFE` band); focal anomaly/bottleneck in high-contrast `#D97706` or `#B91C1C`; secondary categorical series in muted distinct hues (`#0D9488`, `#7C3AED`, `#EA580C`); baselines and competitors in neutral grays (`#D4D4D8`, `#71717A`, `#52525B`, `#18181B`).
- **Bar charts:** Rounded outer corners (`6-8px`), `4px` gap within groups, `16px` gap between categories, solid `2px solid #18181B` baseline, `1px dashed #D4D4D8` horizontal gridlines only.
- **Line and break-even charts:** `2px-3px` straight segments, `8x8px` markers with `#F6F5F2` halo stroke around intersections, dashed reference lines (`stroke-dasharray: 5 5`) with direct annotations.
- **Donut charts (never solid pies):** `~50%` center hole filled with `#F6F5F2`, `2px` white separators, starting at 12 o'clock, one bold `tabular-nums` summary figure centered inside.
- **Inline table strips:** Compact `300x62` SVG CI strips (vertical `#A1A1AA` zero line, rounded `6px` bar, `r = 9` point dot, shared bottom numeric axis) or proportional horizontal bars inside comparison table columns.

### Technical engineering diagram plates

- **Explicit coordinates and layer order.** Author diagrams with explicit 16:9 coordinates rather than fragile auto-layout engines. Render dashed trust/system boundaries (`1.5px dashed #71717A`) and connectors behind nodes so wires never cross text.
- **Role differentiation:** Dashed outline on transparent ground for eliminated steps or external boundaries; diagonal hatching or `#ECEAE6` fill for managed background services; flat `#FFFFFF` with `2px solid #18181B` outline for primary owned components; soft accent fill (`#DBEAFE` or project soft accent) for the primary win or outcome.
- **Connectors and direction.** Use `1px-1.6px` `#18181B`/`#52525B` lines with `10px` rounded elbows and open `7-9px` two-stroke arrowheads, one connector per relationship with labels right above the wire. Read vertical stacks bottom-to-top and process flows left-to-right. Shorten labels rather than shrinking type inside boxes.

## 5. Build, delivery, and eye-verified QA checklist

### Source architecture and interactive presenter view

- **Single semantic HTML source.** Author each slide as `<section class="slide" data-id="unique-slug">`, using `__PG__` for automatic `k / total` pagination and `{{ref:slide-id}}` for dynamic slide references.
- **Built-in presenter controls.** Include zero-dependency keyboard navigation (`P` for viewport-scaled full-screen presentation on `#18181B` surround; `Space`, arrows, `PageUp`/`PageDown`, `Home`/`End`, `Esc`) and `S` to open a synchronized Presenter View window (`#presenter` synced via `BroadcastChannel`) showing live current slide, scaled next-slide preview, elapsed timer (`R` to reset), wall clock, and large-type speaker notes.

### Standalone bundling and delivery

- **Self-contained HTML + print-to-PDF.** Inline all local fonts (`.woff2`, `.otf`, `.ttf`), local images (`.png`, `.jpg`, `.webp`, `.svg`), and CSS tokens as base64 `data:` URIs so the delivered HTML opens offline with zero broken assets. Configure `@page { size: Wpx Hpx; margin: 0; }` with `print-color-adjust: exact` and `break-after: page` (omitted on the final slide), export via headless Chromium `--print-to-pdf --no-pdf-header-footer`, and deliver the PDF alongside the bundled HTML.
- **Editable PPTX / Google Slides exports.** Size to `20 x 11.25 in` (`96 dpi`, `pt = px * 0.75`), map elements to native editable shapes using `Inter` and `Noto Sans KR`, swap unsupported gradients for flat fallback tokens and rounded wire elbows for sharp elbows, and never bundle proprietary fonts.

### One-off production verification probes

Keep editorial wording and punctuation rules in human/agent editorial review rather than committing scripts or CI checks for owner prose preferences (`AGENTS.md` §4). During deck production, run ad-hoc probes against the rendered output before human review:

1. **Template and ref integrity:** Confirm zero unreplaced `{{...}}` placeholders or `__PG__` tokens, zero duplicate `data-id` attributes, zero broken `{{ref:...}}` targets, and non-empty `<aside class="notes">` on every slide.
2. **Secret and localhost hygiene:** Confirm zero API keys, secrets, internal tokens, or `localhost` / `127.0.0.1` URLs appear in source or bundled output.
3. **Font-loading probe:** Await `document.fonts.ready` in headless Chromium and confirm declared primary and Korean faces report `status === 'loaded'`.
4. **DOM geometry and overflow probe:** Render stacked slides at exact `W x (n * H)` in headless Chromium and inspect every visible element per slide for body bottom overflow (`> body.bottom + 1px`), title-rule collision, clipped scroll overflow (`scrollWidth > clientWidth + 1px` or `scrollHeight > clientHeight + 1px`), and child/text `Range` box escape past any bordered/filled/clipped ancestor.
5. **PDF page-count parity:** Confirm `/Type /Page` count in the exported PDF equals the slide count.
6. **Neon-green hex and pixel check:** Verify source CSS/SVG carries no `#00FF00` or `#0A8F0A`, render every slide as an exact `W x H` PNG (`--hide-scrollbars`), and verify zero pixels fall in the bright neon (`G >= 210, R <= 70, B <= 70`) or `#0A8F0A` (`G in [135, 155], R <= 20, B <= 20`) bands, calibrated against both an approved accent slide (must pass) and known-failing `#00FF00`/`#0A8F0A` frames (must fail).

### Editorial and human visual sign-off

Inspect an overview contact sheet plus every individual rendered slide PNG by eye:

- **Editorial review:** Zero banned words, zero stray punctuation (quotes outside contractions, colons, parentheses, em dashes, middots, emoji), zero filler (eyebrows, subtitles, reading guides, citations, self-referential proof), and honest verified integrations and published vendor prices.
- **Layout and type:** Zero clipping, overlap, card-edge collisions, arrow intersections, orphaned Korean/CJK syllables, or shrunk type.
- **Color and media:** Crisp contrast on both light and dark slides, restrained accent usage, zero neon leaks, zero green text or falling green metrics, sharp `>= 2x` screenshots, and intact vector SVG marks.
- **Output parity:** Generous whitespace, no three consecutive identical layouts, and exact PDF-to-HTML slide parity.
