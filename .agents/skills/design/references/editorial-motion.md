# Editorial Motion Reference

Grammar for hairline editorial SVG motion cards, technical diagrams, and page-level layout choreography in `motion/react`. The visual model is a light-mode engineering plate: white cards on warm paper, single-ink linework, hatched shading instead of flat gray fills, drafting registration marks, calm resting loops, and informative hover reveals.

## Canvas, ink, and surface tokens

- **Fixed 16:9 coordinate space.** Draw inside `viewBox="0 0 480 270"` with `preserveAspectRatio="xMidYMid meet"` so hairline strokes keep a constant visual ratio to the illustration at every rendered card size.
- **Single-ink alpha derivation.** Derive every neutral tone from one base ink color via alpha so strokes blend cleanly over hatches and accent washes without muddy opaque grays:

| Role | Ink alpha |
| --- | --- |
| Background dot grid | `7.5%` |
| Outer smooth-corner inner border | `11%` |
| Structural line | `12%` |
| Faint guide / ghost circuit | `28%` |
| Strong line | `30%` |
| Isometric solid edge (single path, no gradient) | `60%` |

- **Stroke weight roles.** Assign each stroke weight one semantic job: `0.5-0.7` for hatch lines, creases, and dashed guides; `0.85-0.9` for structural geometry and frames; `1.0-1.1` for hero paths and active accents.
- **Hatch shading.** Shade side faces, cast shadows, and empty slots with a single-line `<pattern>` using `patternUnits="userSpaceOnUse"`, `rotate(45)`, and a `4-5` unit pitch (adding a finer `-45 deg` pattern for a second tonal step). Never substitute flat gray fills.
- **Dot-grid ground and drafting marks.** Lay a `12`-unit pitch dot grid (`0.55-0.6` dot radius, `7.5%` ink) beneath the drawing. Anchor frames and measurement targets with L-shaped corner ticks, plus-sign crosshairs, ruler ticks with every fourth tick extended, and sprocket rails.
- **Isometric solids.** Build every isometric block from a card-color top face, a recessed left face under hatch, and a right face one tonal step darker. Trace all edges in one path at `60%` ink with zero gradients.
- **Restrained accent triads.** Define each accent as a coordinated triad: (1) a stroke darker than the base hue, (2) a translucent wash whose opacity rises for lighter hues (for example, `14%` for deep indigo vs `56%` for light mint), and (3) a darker text tone meeting at least `4.5:1` contrast on the wash and card ground. Assign one semantic meaning per accent and cap every card at three accents.
- **Label halos and callout backplates.** Halo any label crossing linework with a card-color `stroke` of width `3` and `paintOrder="stroke"`. Place an opaque card-color `<rect>` underneath every tinted callout so underlying hatches and strokes do not bleed through.
- **Smooth-corner card wrapper.** Let one outer container own smooth squircle corners (radius `6`, smoothing `0.6`, inner border at `11%` ink) and mark it so page-wide corner scripts skip it. Do not set `borderRadius` on the SVG or inner drawing root, which bleeds rectangular background behind the squircle curve.

## Composition and annotation grammar

- **Draw the real mechanism.** Illustrate the subject's actual mechanics from real values (a clock advancing across state transitions, a Pareto frontier, a switchboard routing through a lattice), never decorative clip-art, and let the loop demonstrate the claim.
- **16:9 plate balance.** Give roughly two-thirds of the width to the primary figure, separate a readout column behind a single hairline rule, and anchor a caption baseline with left, center, and right annotations.
- **Monospace micro-annotations.** Keep in-drawing labels to short lowercase phrases in one monospace typeface at `6.5-8.5` SVG units carrying concrete values and units (`256d`, `00:04.2`, `conf 0.97`). Join parts with commas or slashes, never interpuncts, reserve capitals for true acronyms and proper names, and index sub-panels numerically (`01`, `02`, `03`) rather than titling them.

## Choreography and animation restraint

- **Single root mode state machine.** Pass one mode string (`hidden`, `start`, `loop`, `hover`, or reduced-motion `static`) to `animate` on the root `motion.svg`, letting each element's `variants` carry its per-mode transition.
- **Drafting-order entrance.** Draw elements in drafting sequence: frame and axes -> dot grid -> objects -> connectors -> labels. Drive linework on a decelerating cubic-bezier such as `[0.22, 0.7, 0.2, 1]`, bring objects in on the playful spring, and stagger by `0.04-0.08 s`.
- **Zero-length stroke dot prevention.** Pair every `pathLength: 0` with `opacity: 0` flipped on at the draw's start delay; a zero-length `stroke-dasharray` with round linecaps otherwise paints a stray dot.
- **Calm resting loop.** Transition into `loop` after a timer outlasting the entrance. Keep one active event per beat (`1.1-2.8 s`), draw the full circuit or trajectory as a faint dashed ghost (`28%` ink), and light only the active event in accent.
- **Geometry-locked keyframe tracks.** Build loop animations as keyframe tracks sharing one `duration`, with normalized `times` computed from exact drawing geometry at module scope so secondary events (such as a cut flash) trigger at the exact fraction where a playhead crosses a boundary.
- **Target brackets and beat-keyed one-shots.** Highlight active targets with four L-shaped corner ticks that spring outward to the target's half-extents (never a closed bounding box). Replay transient bursts (lock rings, shutter flashes) by keying the element to the beat counter.
- **Curve packets and comet tails.** Move packets along curves using precomputed eased `x` and `y` keyframe arrays played linearly (or an arc-length lookup table for constant speed), paired with a trailing comet where `pathOffset = max(0, v - tail)` and `pathLength = min(v, tail)`.
- **Hover reveals withheld detail and pauses the beat.** Hover is never a cosmetic scale-up: it reveals information the resting loop withholds (measurements, dimension callouts, relation labels, exploded layers on dashed lift guides) and freezes the loop beat so revealed detail stays still while inspected.
- **Reduced-motion still parity.** The `static` reduced-motion frame must be a complete, self-explanatory still (typically the hover state's most informative view), never the hidden initial frame with the loop removed.
- **Three spring recipes:**

| Spring | Stiffness | Damping | Mass | Use |
| --- | --- | --- | --- | --- |
| Snappy | `320` | `26` | `0.8` | Hover morphs and bracket snaps |
| Playful | `240` | `20` | `0.9` | Entrance object pops |
| Smooth | `180` | `24` | `1.0` | Structural layout shifts |

- **Safe path morphing and `AnimatePresence`.** Morph SVG `d` only between paths emitted by the same builder function with identical command sequences. Key every `AnimatePresence` child to its beat with `exit` strictly shorter than the beat interval so exiting layers never stack up.

## Pointer-tracking physics and React/SVG invariants

- **Off-render-path pointer physics.** Store pointer coordinates or hover blend factors in a `useSpring` and derive every dependent property (yaw, perspective shift, reticle offset) through `useTransform`, never React state.
- **Single-clock continuous motion.** Drive continuous motion from one `useMotionValue` clock advanced in `useAnimationFrame` by `Math.min(delta, 64)` (clamping background-tab spikes), derive geometry with `useTransform`, and commit to React state only on discrete slot changes via `useMotionValueEvent`.
- **Unique sanitized SVG `<defs>` IDs.** Suffix every `<pattern>`, `<clipPath>`, `<mask>`, and `<gradient>` ID with `useId()` stripped to `[A-Za-z0-9_-]`. Duplicate IDs across cards resolve to the first card's `<defs>` (hiding that card blanks siblings), and colons break `url(#id)`.
- **Dual viewport gating and hydration safety.** Gate the one-time entrance on `useInView({ once: true })` and the resting loop on a live `useInView` so off-screen cards pause timers and infinite tracks. Check `useReducedMotion() === true` because the hook returns `null` during SSR. When pivoting SVG elements around a fixed drawing coordinate, set `transformBox: "view-box"` with `originX` and `originY` in px (Motion defaults to `fill-box`).

## Page-level layout choreography

- **Stack-to-grid FLIP deals.** Settle the final grid layout first, read source and destination rects, then animate each destination card from `translate(dx, dy) scale(sx, sy)` to identity via the Web Animations API.
- **Collapsing backdrop curtain.** Pin a collapsing backdrop's pixel height on an absolutely positioned curtain, drop its in-flow band to height `0` before measuring rects, and animate the curtain from `scaleY(1)` to `scaleY(0)` from the top edge so destination rects never drift.
- **Staggered flight hygiene.** Set `fill: "both"` on staggered flights so cards do not flash before their delay, fly only the first viewport of cards (fading the rest in), fade the stack prop out within `180 ms` as real cards depart, and reveal accompanying copy after each card lands.
- **Zero-flash phase state and cleanup.** Drive deal phases with one root attribute (`stacked`, `flying`, `done`) set to `stacked` by an inline pre-paint script only when motion is permitted. Cancel every animation handle and clear inline styles on completion and before mid-flight interactions or View Transitions. Check `prefers-reduced-motion` in script before calling `element.animate()` because CSS `animation: none` leaves Web Animations running.
- **View Transitions for reorders and shared markers.** Wrap filter or sort reorders in `document.startViewTransition` with unique `[a-z0-9-]` + hash `view-transition-name` per card. For a sliding active indicator (such as a tab underline), use one shared `layoutId` or one `view-transition-name` applied exclusively to the active marker.

## Card archetype catalog

| Archetype | Drawing | Resting loop | Hover reveal |
| --- | --- | --- | --- |
| **Annotated Viewfinder** | Perspective workspace grid with objects and a side strip of indexed snapshots | Corner ticks lock onto one object per beat; comet packet travels to the snapshot strip | Adds normalized coordinates, confidence readout, and crosshair guides while snapshots fan out |
| **Signal Prism Fan-Out** | Single input stream feeding a glass prism splitting into four accent lanes | Diamond marker drifts along each lane with comet dashes along connecting fibers | Deepens prism into a hatched exploded solid and drops one synchronized cursor across all lanes |
| **Isometric Archive Scanner** | Stacked archive of hatched isometric slabs containing a few accent records | Translucent scan plane sweeps the matrix while matching records illuminate in place | Lifts matching records onto an upper plane along dashed lift guides with dimension callouts |
| **Lattice Switchboard** | Four input ports and four output ports routed through one isometric lattice | Illuminates one route per beat with a traveling comet packet | Lights the entire mesh simultaneously, each route in its source port's accent |
| **Multi-Stage Pipeline Funnel** | Four ruled stages: fan-in tokens, filter gate with reject bin, narrowing throat, output window | Tokens glide at constant speed through all four stages | Washes the throat in accent and shows a compression ratio callout beneath the window |
| **Track Timeline** | Index slate, floating candidate cards, and a multi-track timeline on one plate | Sweeps a cursor while selected items ride curved rails into timeline tracks | Brackets the range with in/out marks, snaps items to boundary brackets, and dims unselected cards |
| **Knowledge Graph** | Source strips, event nodes on a spine, entity glyphs, and a query panel | Traces one lookup per beat from nodes through entities to grounded references | Holds the graph steady and reveals relation labels, legend, and axis notes |
| **Path Planner** | Perspective surface plane, moving marker, target zone, readout, and status bar | Moves the marker along one arc as a phase ruler advances and status bar fills | Pauses the beat and labels waypoints, vanishing guides, and the plane |
| **Pareto Frontier** | Plotted frontier curve with coordinate axes and live readout | Walks a point along the frontier with live drop-lines to both axes | Hatches the dominated region and labels the knee point |

## Visual QA and deterministic captures

- **Four-view visual check.** Before shipping a card, verify (1) a settled-loop grid at target card size on warm paper inside its `6 px` smooth-corner frame (<= 3 accents), (2) a resting-vs-hover side-by-side confirming withheld detail reveals cleanly without overlap, (3) a 60 fps multi-phase clip + storyboard stills spanning `start -> loop -> hover -> loop`, and (4) a `prefers-reduced-motion: reduce` still confirming complete standalone clarity.
- **Deterministic frame stepping.** Motion drives SVG opacity and transform tracks on the Web Animations clock, which virtual clocks like Playwright's `page.clock` do not advance. Delete `Element.prototype.animate` in an init script or set `MotionGlobalConfig.useManualTiming` before any animation starts.
- **Simultaneous multi-card hover.** Dispatch a bubbling `pointerover` event with `relatedTarget: null` on an inner element of each card so React fires `onPointerEnter` on all cards at once for comparison captures.
