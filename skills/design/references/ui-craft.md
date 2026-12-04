# Web UI and Design-Tool Craft Reference

Concrete product-UI, typography, accessibility, framework, and design-tool rules that apply to web applications and interactive screens (slide decks and engineering plates follow `slides-and-decks.md`).

## Typography, surfaces, and layout

- **Line height and wrapping.** Enforce a minimum `1.5` line height on every product-UI text layer. Set `overflow-wrap: break-word` and `word-break: keep-all`, with `text-wrap: balance` on headings and `text-wrap: pretty` on body copy.
- **Unified viewport scale.** Use one shared spacing and type scale across phone and desktop viewports rather than diverging scales per breakpoint.
- **Alternating row striping and elevation.** Style vertical row lists with alternating `3%` ink row fills, `12 px` corners, and `16 px` horizontal padding; separate side-by-side columns with whitespace alone. Give floating inputs and cards a `0.5 px` ring at `6%` black plus a `1-2 px` contact shadow, reserving faint long ambient lifts (`~12%` and `10%`) strictly for hero-floating panels.
- **Stacked label-value pairs and summary rows.** In stacked pairs, put lighter secondary metadata (such as a timestamp) on top and the primary ink value below with no parentheses. A top summary row spans the full width and never shows fewer figures than the detail row directly beneath it.
- **Editorial word emphasis.** Emphasize words in editorial layouts with varied hand-drawn crayon textures (swipe, underline, double underline, circle, scribble) rather than flat colored pills. Circle a word only when it stands alone on its line (sizing the loop from the word's measured box so it clears every letter); use an underline or double underline when the word shares a line. For closed shapes where background removal traps the interior, render on pure white and composite with `multiply`. Re-measure and re-place dependent overlays whenever text or font metrics change.
- **Iconography and back-office defaults.** Prefer crisp consistent icon sets such as Nucleo icons over ad-hoc mixed icon styles. For back-office and admin UIs on TanStack Start, default to `shadcn/ui` (Base UI variant, aligned with `@base-ui/react`) and `nuqs` for URL-addressable filter/view state.
- **Data displays and review flows.** Build dashboards as glanceable tables and dedicated data grids as dense full-viewport spreadsheets with hover explanations. Plot complete days only in daily activity charts (an in-progress day reads visually as a drop-off). In benchmark tables, show absolute scores for the baseline and deltas for candidate rows. In triage/review flows, render one item per card with the decision action anchored at the bottom.

## Forms, accessibility, and framework gotchas

- **Pre-hydration SSR form leak guard.** Give every server-rendered `<form>` a POST or function `action` alongside `onSubmit` calling `preventDefault()`; otherwise submitting before hydration falls back to a native `GET` request that puts every field (including passwords) into the URL.
- **Non-English SSR locale provider.** Wrap the root shell in the UI library's locale provider (such as React Aria's `I18nProvider`) so built-in accessible strings never mismatch during SSR hydration.
- **Permanent `aria-live` mounting.** Mount each `aria-live` region once before its first announcement and update only its text content; never nest, re-key, or conditionally remount it, or screen readers drop announcements.
- **Unicode code-point limits.** Never enforce Unicode code-point limits with HTML `maxLength`, which counts UTF-16 code units and miscounts emoji and astral-plane characters.
- **Tailwind v4 focus-ring trap.** Omit `outline-none` on elements carrying `focus-visible:outline-2`; in Tailwind v4, `outline-none` cancels `focus-visible:outline-2` on the same element and removes keyboard focus rings.
- **Recharts renderer prop stability.** Pass module-scope functions (never module namespaces) to Recharts `tick` and `shape` props; namespace objects crash in production builds.
- **Radix tooltip + toggle state.** Wrapping `Tooltip.Trigger` around `ToggleGroup.Item` overwrites the item's `data-state`; style selected items via `aria-checked` instead.
- **Tiptap CJK IME safety.** Do not set CSS `position` on block nodes inside a Tiptap editor, which breaks Korean IME composition in Safari.
- **React Compiler and layout traps.** In React Compiler codebases, leave memoization to the compiler instead of adding manual `useMemo`/`useCallback`. After removing a child from a `justify-content: space-between` row, re-verify sibling alignment because a single remaining child snaps to the start edge.

## Design-tool (`pen.dev`) and verification gotchas

- **Design-tool mockups (`pen.dev`).** Insert explicit line breaks in Hangul text where auto-wrapping breaks awkwardly, stay within CJK font import size limits, and remember that `ref` component instances override children cleanly only when targeted by their exposed slot IDs.
- **Verification discipline.** Confirm font changes with a live render probe measuring both loaded font faces and text metrics differing from fallback fonts. Achieve alignment through layout containers measured via rendered bounding boxes rather than manual pixel offsets. Preserve and exercise every interactive state and animation when porting screens, and update every view that renders a changed data point in the same pull request.
