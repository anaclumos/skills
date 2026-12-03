# Video Production Reference

Production craft, timing math, capture hygiene, tooling gotchas, and verification gates for motion-graphics launch films, narrated product walkthroughs, and live-action commercials.

## Universal baseline

- **Native resolution and frame rate.** Build external video at 4K (`3840x2160`) and `60 fps` from the start; never upscale a lower-resolution master.
- **Script first, viewer first.** Write for a viewer seeing the product for the first time under `voice`, using `Gemini 4 Neon` (`gemini-4-neon`) to draft voiceover lines under the owner's tone rules rather than a stiff default seat. Every visual earns its screen time by showing how the viewer's work changes; cut any shot the narration does not explain, and drop defensive caveats about missing data, limits, or accuracy.
- **Approved media processors and excluded TTS.** Route voice, music, image, and video generation strictly through the project's documented media processors and brand settings; ask before choosing an unrecorded processor, and never voice anything with xAI Grok text-to-speech.
- **Audio fades, picture holds.** Fade sound out cleanly at the end (typically `2.0 s`), never fading the picture to black over the closing card.
- **Clean palette and official marks.** Use only the project's documented design palette with zero unbranded neon green (`#00FF00`, `#0A8F0A`), including inside captured UI crops. Embed official vector SVG marks wherever external platforms, tools, or languages appear rather than placeholder icons or bare text.
- **Ground-up rebuilds on structural change.** Reuse only intact, unmodified sections. Whenever scene count, phrasing, or rhythmic cadence changes, rebuild the timeline, composition, and audio from scratch instead of patching onto an old edit.
- **Preserve rigs until sign-off.** Keep capture scripts, raw takes, voice clips, and intermediate renders on disk until the final export is approved. Deleting them turns a single-line tweak into a full re-record. Run long captures and renders in the background at the longest available timeout so session restarts do not abort mid-run.
- **Delivery integrity.** Keep working cuts out of shared delivery folders; back up any replaced final before overwriting in place, and verify uploaded artifacts against the local MD5 checksum.

## 1. Motion-graphics launch films

### Rhythm, grid, and shared timeline

- **Integer beat grid at 60 fps.** Lock the entire film to one unwavering BPM whose beat and eighth-note subdivisions divide `60 fps` into exact integers, eliminating sub-frame rounding drift. At `120.000 BPM`:
  - `1` beat = `30` frames (`0.500 s`)
  - `1` eighth-note step = `15` frames (`0.250 s`)
  - `1` 4/4 bar = `120` frames (`2.000 s`)
- **Even hypermeter.** Size every scene in `2`-bar or `4`-bar phrases with zero odd `1`-bar or `3`-bar splices so musical hypermeter never stumbles across cuts.
- **Single source of truth.** Export every scene boundary, bar offset, downbeat, and offbeat cue from one shared `timeline.ts` module imported by both visual components and audio scripts. Enforce structural grid math at load time (integer frames/steps and valid bar bounds), keeping syncopated offbeat placement under editorial and listening review rather than a build gate.
- **Rhythm Heaven choreography.** Ride one steady, grounded on-beat 4/4 pocket (steps `0, 2, 4, 6` in a 0-indexed 8-step bar) across the film. Reserve syncopated eighth-note runs (0-indexed beats `1, 1.5, 2, 2.5` = steps `2, 3, 4, 5`) as earned punctuation at two or three peak moments (such as a pain reveal or payoff burst) so offbeats retain surprise instead of fatiguing the viewer.

### Copy and story arc

- **Under 10 words on screen.** Keep fewer than `10` words visible on screen at once (ideally `2` to `6` punchy words). Cut multi-clause subtitles, caption walls, and explanatory footnotes.
- **Zero stack plumbing.** Never put internal service names, event buses, checksum schemes, infrastructure-as-code templates, queue topologies, or packaging wrappers on screen. Focus strictly on user pain, action, and outcome.
- **Reusable launch-film arc.** Ride the locked 2-bar/4-bar grid through one tight narrative arc: (1) hook establishing the viewer's core job, (2) concrete operational pain visualized before the product appears, (3) beat-synced turn crossing out each pain, (4) product reveal, (5) fast low-friction setup, (6) direct payoff mirroring the pain visual with the problem resolved, (7) compact side-by-side live demo showing only integrations verified to authenticate and work out of the box, (8) optional comparison grounded strictly in official published vendor pricing at an explicit scale (marking non-public vendors `Unpublished`), (9) headline proof metrics, and (10) the closing end card.

### Visual geometry, scrims, and layout

- **Flat geometry only.** Render backgrounds as flat solid colors (for example, dark charcoal `#18181B` paired with warm off-white `#F6F5F2`, or the project's documented brand tokens) because subtle gradients band in 8-bit H.264. Use zero `box-shadow` or `drop-shadow` in motion-graphics compositions.
- **Restrained holding bars.** Never wrap active cards, rows, or pills in colored border outlines or dashed focus boxes, and never add arbitrary sequential wobbles, tilts, or blinks to peer chips just to fill holding bars. Let clean flat layouts hold still and breathe.
- **Center-weighted scrims.** Behind white or accent headlines over media-tile walls or video grids, place a dark center-weighted scrim (`0.90` opacity at center tapering to `0.50` at the edges, with a blurred center band behind the text) so headlines stay legible at 4K.
- **Mid-transition z-index checks.** Inspect stacking order on mid-transition frames as well as resting frames so no badge, arrow, connector, or pill slides underneath a sibling card.

### Studio music, time-stretching, and mastering

- **Real studio music over raw synthesis.** Generate a continuous, splice-free instrumental track with a studio music model (such as Google Lyria) rather than hand-coded oscillators, avoiding vocals or shrill lead synths. Layer subtle studio cue SFX only on peak visual hits.
- **Time-stretch and phase-lock to `0.000 s`.** Resample to `48 kHz` and time-stretch to exact `120.000 BPM` via `aresample=48000,atempo=TARGET_BPM/SOURCE_BPM`. Compute a `librosa` onset-strength envelope (`hop_length=64`) and grid-search phase offsets in `[0, 0.500) s` in `1 ms` steps to maximize mean onset strength on the `0.500 s` beat grid. Trim at the winning phase with `atrim=start=<ph>:duration=<D>,asetpts=PTS-STARTPTS` and apply a half-sine tail fade (`afade=t=out:st=<D-2>:d=2.0:curve=hsin`).
- **Beat-drift verification (`<= ±10 ms`).** Verify beat alignment directly on both the dry music stem and the final AAC-muxed `.mp4` (never relying on synthetic SFX hits). For every `8 s` window across the film, sweep lag in `[-40, +40] ms` in `1 ms` steps against the `0.500 s` beat grid and fail if maximum absolute drift exceeds `10 ms`. Confirm `8` to `14 dB` bar-line energy jumps at major scene transitions.
- **Mastering target.** Master launch-film audio to `-14.0 LUFS` (`±0.5 LU`) with true peak `<= -1.5 dBFS` (measuring integrated loudness via `ebur128=peak=true` and limiting cleanly with `alimiter` or two-pass linear `loudnorm`).

### Remotion and FFmpeg rendering gotchas

- **2D tilt workaround for Chrome paint bug.** Remotion running on Chrome for Testing intermittently leaves compositor tiles unpainted on random frames, most often under 3D CSS transforms (`perspective` + `rotateX`). Flags such as `--gl=angle`, `--gl=swangle`, lower concurrency, and `--run-all-compositor-stages-before-draw` do not eliminate it. Draw tilted planes in 2D instead using `scaleY(cos theta)` paired with `rotateZ`.
- **BT.709 color-matrix fix (`format=gbrp`).** FFmpeg's `scale` filter silently skips color-matrix conversion between two YUV formats, shifting colors when encoding full-range BT.601 JPEG sequences to TV-range BT.709 H.264. Route through planar RGB in the middle and stamp container and bitstream tags explicitly:
  - Encode filter: `scale=in_range=full:in_color_matrix=bt601,format=gbrp,scale=out_color_matrix=bt709:out_range=tv,format=yuv420p`
  - Encode flags: `-c:v libx264 -preset slow -crf 14 -profile:v high -level 5.2 -color_range tv -colorspace bt709 -color_primaries bt709 -color_trc bt709 -movflags +faststart`
  - Mux bitstream filter on `-c:v copy`: `-bsf:v h264_metadata=colour_primaries=1:transfer_characteristics=1:matrix_coefficients=1:video_full_range_flag=0`
  - Verify by reading back a known solid brand color from the encoded `.mp4`.
- **Always pass `-nostdin`.** Include `-nostdin` on every `ffmpeg` command inside shell loops or voting scripts; without it, FFmpeg consumes piped stdin and silently truncates PSNR logs or loop iterations.
- **Composition size and scale parity.** Match Remotion's composition dimensions to `--scale` so final frames land at exact `3840x2160`: render a `1920x1080` composition with `--scale 2` (or a `3840x2160` composition with `--scale 1`; passing `--scale 2` to a `3840x2160` composition produces 8K `7680x4320` frames).
- **Two-pass `60 dB` PSNR vote + targeted tie-break.** A `1 fps` contact sheet misses single-frame Chrome tile flicker. Render the full sequence twice (`pass a` and `pass b`) as 4K JPEGs (`--sequence --image-format jpeg --jpeg-quality 95` with the matched `--scale`), then run `[0:v][1:v]psnr=stats_file=...` across every frame (treating `inf` as `999`):
  1. Keep `pass a` wherever `psnr_avg >= 60 dB`.
  2. Group frames below `60 dB` into merged contiguous ranges (bridging gaps `<= 10` frames) and render a targeted `pass c` only on those ranges.
  3. Pick whichever of `a` or `b` agrees with `c` at `>= 60 dB`.
  4. For any still-disputed frame, render a single-frame `pass d` at `--concurrency 1` and vote against `a`, `b`, `c`.
  5. Abort the build if any frame remains unresolved; otherwise hard-link the winning frames and verify exact frame count before encoding.

## 2. Narrated product walkthroughs and screen recordings

### Pacing, framing, and demo structure

- **Length and scope.** Keep standalone product demos to about three scenes in under `2` minutes; keep full narrated product presentations (slides plus live demo) under `5` minutes.
- **2x2 quadrant grid + flat magnifier.** Instead of slow full-screen scrolling, cut each demo scene to its four most important shots laid out in a 2x2 grid (for example, four `1600x900` rounded cells on a `3840x2160` canvas with room below for burned-in captions). Hold upcoming shots on their first frame and finished shots on their last frame, dimming inactive cells slightly (`~0.42` brightness blend) while the active cell plays at full brightness.
- **Sharp, unhurried magnifier.** Pop a flat loupe (a solid light ring with zero drop shadow and no colored focus border) directly from the source take's native pixels, never scaling above `~2x` source pixel size so UI text stays crisp. Enforce a minimum `2.0 s` hold after landing and at least `0.8 s` cubic ease-in and ease-out so zooms never snap back or feel jarring.
- **Clean account state and minimal configuration.** Start from one-click deploy on a fresh, clean account state, and scope every console view to that deploy so visible names and counts match the narration verbatim. Change a filter or setting on screen at most once; run every other step on its defaults.
- **Voiceover never waits for the screen.** Lay narration lines end-to-end with short, even gaps (for example, `0.35 s`). For any pre-action screen stretch that lags its spoken cue, binary-search a playback speed multiplier (capped, e.g., `16x`, respecting speed caps over embedded camera eases) until the visual event lands on the exact spoken word. Show a small flat speed badge (`1.5x`, `8x`) whenever effective playback reaches `>= 1.2x`. When an embedded demo clip carries its own audio quote, play it at `1.0x` with narration paused and the music bed smoothly ducked to silence (`0.6 s` ramps).
- **Action-verb-to-screen and slide-chart sync.** Time-sync every spoken action verb directly to the matching on-screen action. On narrated slides, avoid static walls: capture incremental slide states as 4K PNGs, compute pixel-diff bounding boxes between consecutive states, and trigger smooth wipes (`0.5 s`) or fades (`0.35 s`) anchored to the exact Whisper word timestamps in the narration.

### Voice auditioning, synthesis, and diction checks

- **Objective voice auditioning.** Audition candidate voices on representative technical lines by measuring fundamental frequency (`F0` median, p10, p90 Hz via YIN/CMND across `50-400 Hz`, validated against synthetic control tones at `90`, `120`, and `210 Hz`), natural speaking rate (`words/s`), and round-trip Whisper transcription diff count against the script.
- **Initialism pronunciation break check.** TTS models occasionally stutter or split initialisms into fragmented syllable pauses. Scan the RMS energy envelope (`320`-sample window, `80`-sample hop at `16 kHz`) across each initialism's Whisper span and flag any internal dip exceeding `25 dB` below the preceding peak.
- **Post-synthesis pace control.** Some TTS endpoints reject a `speed` parameter at synthesis time. Trim leading and trailing silence using the clip's measured voice envelope (keeping `60 ms` lead and `120 ms` tail) and apply a uniform `atempo` adjustment at `48 kHz` stereo PCM so pace stays uniform across every line.

### Cap screen capture craft

- **Live 60 fps scripted captures.** Record live application windows in Cap at a true `60 fps` (`cap-cli record start --window <WID> --fps 60 --detach --json`), never from low-fps remote browser streams. Because `--window` captures the window's screen region, bring that window to the front and keep it unobstructed for the whole take.
- **Prevent macOS display lock.** A locked Mac screen causes ScreenCaptureKit to return zero displays and Cap to list zero windows. Run `caffeinate -d` across the recording session, and test unlocked state with `cap doctor`'s `screenCaptureKit` check rather than `ioreg`'s `CGSSessionScreenIsLocked` (which disappears on unlock instead of turning `false`).
- **Detached recording `EXIT` trap.** Touch a `.recording` sentinel file on `record start --detach` and stop Cap inside a shell `EXIT` trap so an early script failure never leaves Cap recording.
- **Obstruction logging and flat-margin scan.** On an interactive Mac, another window or notification can cover a take at any moment. Poll the frontmost app every `0.2 s` during capture, log transitions, and scan the export for covered frames (such as verifying that a known flat page margin stays flat) before cutting.
- **Full-JSON Cap project config updates.** `cap-cli project config set --settings-json` replaces the entire project config and resets omitted fields to defaults. Always read the full JSON back first, modify only the desired keys, and express crops in `background.crop` (`position` and `size` in source pixels).
- **Manual zoom anchor formula.** Cap's manual zoom coordinates `(x, y)` set the fixed point in the frame, not the zoomed viewport's center. To frame a target box centered at coordinate `c` at zoom factor `z` inside a frame of width `W` (and analogously for height `H`), compute `a = (c * z - W / 2) / (z - 1)`, clamped so both edges of the zoomed view stay inside `[0, W]`.
- **Chrome blank new-tab `0.17 s` cut offset.** Chrome paints a blank white new-tab page `0.19` to `0.29 s` after a click that opens a new tab. End the pre-click shot `0.17 s` after the click and cut into the destination tab once it has painted so the blank flash never shows.
- **Browser and terminal sync marks.** Inject a brief (`400 ms`) high-chroma fixed corner square (`#ff00ff`) via JavaScript at the start and end of a browser take to align script timestamps to video frames. In `tmux` popups, `bg=magenta` renders in the terminal's own palette (muted RGB rather than pure `#ff00ff`), so use `colour201` or calibrate detection against a color sampled from a capture.
- **On-camera secret hygiene.** Never show API keys or presigned URL query strings (`X-Amz-Credential`, `X-Amz-Security-Token`, `X-Amz-Signature`) on screen: inject keys off-camera, start terminal agents with `FORCE_HYPERLINK=1` so markdown links print only their label, and play presigned media inside a blank tab's `<video>` element with media fragments (`#t=start,end`) rather than the address bar. Where a CLI agent intercepts a bare `/` for plugin autocomplete, send `/m` as one keystroke to reach `/mcp`.
- **Strict asset naming.** Name each demo asset after its source object; if a planned asset fails to arrive, drop it instead of reusing its filename for another take.

### Audio mixing, Whisper captions, and per-segment encoding

- **Loudness and music balance.** Master narrated presentations to `-15 LUFS` with true peak `<= -1.5 dBTP` via two-pass linear `loudnorm`. Place a calm lo-fi music bed `~13 LU` under the measured voice stem (`gain_db = (voice_lufs - 13.0) - music_raw_lufs`), joining looped beds with `4 s` `acrossfade` transitions and fading out over the final `2.0 s`.
- **Transcribe the final mixed audio.** Take caption word timings from Whisper run on the final mastered audio (`final.m4a`), not on pre-edit voice clips, because edit assembly shifts timings. Re-transcribe the final exported `.mp4` afterward to verify every cue against spoken words.
- **Onset/offset caption snapping.** Correct two systematic Whisper artifacts:
  1. Whisper pulls a cue's first word back into the preceding pause by up to `~0.7 s`.
  2. Whisper compresses multi-word spoken numbers (for example, `$4.85`, spoken as "four dollars and eighty-five cents") into one token that ends early.
  Snap every cue start to the voice track's measured RMS onset and every cue end to its measured RMS offset (with a small end pad clamped before the next cue). Audit the final export to list every stretch where the voice track is active (`> -45 dBFS`) while no caption shows.
- **Burned-in ASS subtitles.** Render burned-in captions in the brand sans-serif font below the picture using `PlayResX: 3840`, `PlayResY: 2160`, `WrapStyle: 2`, and a flat box (`BorderStyle: 3`, `Shadow: 0`).
- **Per-segment encoding.** Encode each slide and demo scene separately rather than in one giant pass: write high-fidelity intermediates (`yuv444p`, CRF `8`), burn ASS captions into `yuv420p` BT.709 `.mp4` segments (`-preset slow`, `-tune stillimage` for slides, `-tune film` for live video, `-g 240`), assert exact frame count per segment, then stream-copy concatenate (`-f concat -c copy`) and mux audio with `-movflags +faststart`. For `100 MiB` Git-host limits, a `10`-minute `1440p60` screen recording fits cleanly at `libx264 -preset slow -crf 19`.

## 3. Live-action commercials, recreations, and homages

### Look, camera, and pacing

- **Real commercial aesthetic.** Target natural light, a muted grade, and a still or gently handheld camera. Avoid synthetic zooms, wide AI establishing shots, and AI-rendered text (render title cards, overlays, and UI screens deterministically in HTML or PIL, and place official logo files verbatim).
- **Spot structure and dialogue density.** Keep spots to `30 s` or less unless requested, reserving the final `~10 s` for a message card and URL card (`setup -> product output -> action -> silent payoff -> two cards`). Write dialogue at `22` to `36` words per `10 s` as spoken, and script silences as explicitly as spoken lines.
- **Homage format.** When building a homage rather than a multi-cut recreation, restage the reference scene's blocking and silences as one continuous take.
- **Natural set audio.** Give each speaker one consistent voice at natural pace, with nothing muffled, dubbed, patched, or accompanied by synthetic chimes. Keep the scene's own ambient audio lowpassed and fading under the end cards.

### Lip-sync avoidance, voice locking, and continuity

- **Avoid frontal AI lip sync.** Prefer mouthless characters, off-screen lines, profile or partially occluded angles, and silent reactions over sustained frontal talking-head shots.
- **Listening-model verification.** Judge lip sync, audio splices, and voice match with an audio-listening model rather than by eye. Pair listening checks with per-speaker `F0` continuity (`librosa.pyin`, `65-330 Hz`, mapped via Whisper word alignment to script speakers).
- **Multi-speaker voice locking without retiming.** When generative video takes drift in speaker timbre across shots:
  1. Transcribe with `faster-whisper` (`word_timestamps=True`, `condition_on_previous_text=False`) and sequence-match words to the speaker-tagged script.
  2. Merge consecutive words by the same speaker (bridging gaps `< 2.5 s`) and extend boundaries into active speech (`RMS > 0.015`) or adjacent gap midpoints.
  3. Convert short per-turn windows through speech-to-speech voice conversion (preserving exact timing and prosody) and splice them back into a gain-gated copy of the native audio with `20-30 ms` ramps so room tone and foley outside speech stay native with zero timing drift.
- **Cast and room continuity.** Stack character and set stills into one reference contact sheet first, then build per-shot start frames from earlier approved frames so lighting, wardrobe, and room geometry share one room across every cut. Describe each voice separately in prompts.
- **Spectral rolloff muffle check.** Compare high-frequency spectral rolloff of every voice-converted or mixed segment against each take's raw input audio to catch muffled passes before assembly.

### Editing, recreations, and iteration discipline

- **Commissioned reference recreations.** Ordinary references borrow only rhythm and energy; when a recreation is explicitly commissioned, match the reference film's composition, orientation, framing, blocking, comedy rhythm, and cut timing while swapping in the product and original brand styling (never copying proprietary UI components or visual identity). Verify fidelity with FFmpeg shot-cut alignment (`select='gt(scene,0.22)',showinfo` within `±0.2 s` of reference cuts) and per-shot SSIM.
- **Cut hygiene.** Normalize every clip to the target size, frame rate, and `48 kHz` stereo audio before cutting. Cut frame-exact on physical action, on the beat, or on a take's own camera cuts; never jump-cut inside a continuous shot. Join audio only inside pauses (using `30 ms` triangular crossfades), and run picture and sound in separate FFmpeg passes whenever one combined graph stalls.
- **One variable per paid regeneration.** Change one thing per paid regeneration so each take answers one question. Check credits and price the batch first, submit in parallel within provider concurrency limits, rejoin dropped jobs instead of resubmitting, and log each job record and cost beside its output.
- **Likeness, truth, and IP guardrails.** Never evade a likeness or IP block; parody of a real person requires legal sign-off. Every on-screen claim must reflect real product output word for word, with estimates labeled and compressed speed noted in fine print.

## 4. Eye-and-ear verification gates

Judge every cut strictly by what a human sees and hears, never by exit status. Run signal and render measurements as one-off production verification probes using standard CLIs (`ffmpeg`, `ffprobe`, `librosa`, Whisper) rather than committing repository scripts or CI checks for editorial preferences (`AGENTS.md` §4). Calibrate every detector against positive controls (and approved-pass controls where color thresholds apply) before trusting a clean pass.

| Domain | One-off signal / render probe | Pass criterion | Calibration control |
| --- | --- | --- | --- |
| **Build and secrets** | Typecheck (`tsc --noEmit`), secret and `localhost` grep | Zero type errors; zero API keys, `X-Amz-*` tokens, or `localhost` URLs in sources or cues | Inject one dummy key into scratch input |
| **Render integrity** | 2-pass `60 dB` PSNR vote + targeted 3rd/4th tie-break + exact frame count | Zero unresolved frames; every segment and final `.mp4` matches planned frame count | Confirm PSNR probe flags a perturbed test frame `< 60 dB` |
| **Color and palette** | Source hex check (`#00FF00`, `#0A8F0A`), full-frame neon scan (`G >= 210, R <= 70, B <= 70` or `G in [135, 155], R <= 20, B <= 20`), and BT.709 readback | `0` banned-color frames; sampled solid brand fill matches target RGB | Pass an approved project accent frame and reject known `#00FF00` and `#0A8F0A` frames |
| **Capture hygiene** | Frontmost-app log + flat-margin obstruction scan; secret and unwanted-spend OCR (`1 fps` + `6 fps` on agent scenes) | Zero covered frames; zero API keys, `X-Amz-*` strings, or unapproved spend figures | Run OCR on a control frame with test `X-Amz-` or dollar text |
| **Magnifier pacing** | Inspect timeline land, hold, and ease durations | Holds `>= 2.0 s`; ease-in and ease-out `>= 0.8 s` | Verify timeline audit flags a `1.0 s` hold or `0.4 s` ease |
| **Loudness and mix** | `ebur128=peak=true` on final muxed `.mp4` | Launch films: `-14.0 ±0.5 LUFS`, peak `<= -1.5 dBFS`; narrated demos: `-15.0 LUFS`, peak `<= -1.5 dBTP`, music `~13 LU` under voice | Verify measurement on an unmastered clip |
| **Beat and energy sync** | `librosa` onset-strength drift over every `8 s` window on final `.mp4` + bar-line energy delta | Maximum absolute drift `<= 10 ms`; `8-14 dB` jumps on major transitions | Shift audio by `25 ms` and confirm failure |
| **Captions and timing** | Final-export Whisper re-transcription vs script; onset/offset audit; active-voice-without-caption check | Word-for-word match; tight onset/offset snap; zero active-voice (`> -45 dBFS`) stretches missing visible captions | Drop one cue, plant timing shifts, and mask caption band on a 3 s control clip |
| **Voice and live action** | Initialism dip scan (`<= 25 dB`), `F0` continuity (`librosa.pyin`), spectral rolloff muffle check, recreation cut alignment (`< 0.2 s`) and SSIM | Zero broken initialisms; consistent per-speaker `F0`; no rolloff loss; all reference cuts matched | Test `F0` tracker on `90/120/210 Hz` tones and dip check on a stuttered clip |

### Editorial and human sign-off

1. **Editorial review.** Check scripts, cards, captions, and speaker notes for banned words, `< 10` visible words per scene on launch films, zero stack/plumbing jargon, and truthful product claims.
2. **Full-film contact sheet.** Inspect a `1 fps` contact sheet of the entire final export to catch stray scene cuts, blank tab flashes, covered frames, or layout jumps.
3. **4K still inspection.** Open full-resolution 4K stills of every new or modified scene, every slide state, every quadrant with its magnifier landed, and mid-transition frames to check typography, scrim contrast, z-index order, and vector SVG logos.
4. **End-to-end listen.** Listen to the full final `.mp4` from start to finish on real speakers or headphones for vocal naturalness, pronunciation, pacing, music separation, caption readability, and a clean audio-only tail fade.
5. **Final delivery check.** Confirm file size fits the target platform cap, confirm local and uploaded MD5 checksums match, and never post publicly without explicit approval.
