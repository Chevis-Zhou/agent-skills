# Capture and acceptance contract

## Comparable evidence

For each capture, record URL, timestamp, browser/engine, CSS viewport width and height, `innerWidth`, DPR, screenshot pixel dimensions, zoom, scrollbar/content width, color scheme, motion preference, section anchor plus scroll offset, selected tab/slide, open states and capture timing. Record the font face that rendered, not just the declared font stack.

Reference and local must use equivalent conditions. Wait for fonts, image decoding, selected video/still frames and responsive transitions to settle. Prefer measurable readiness over a fixed delay. First scroll normally through lazy/reveal sections, then reset and follow the same recorded sequence. Document any browser state override.

Capability probe: verify viewport controls with reported CSS sizes and screenshot dimensions before collecting the matrix. Read fresh DOM state before locating a control; scope duplicate link labels to navigation/section. Feature-detect APIs; a restricted evaluator may omit `document.fonts`, `getAnimations()` or CDP. Use the documented tool path or another supported browser. Repeated API/selector errors require changing the approach, not blind retries.

Store original captures at native resolution. A comparison viewer may downsample both halves equally, with its scale documented. Shared crops use the same pixel rectangle; a section transplant may use explicit per-image bounds of equal dimensions, with both origins recorded. Document DPR and verify outer geometry independently. Never resize or automatically register images to make the comparison look closer.

For a dynamic/noisy reference, capture the same reference state twice before interpreting pixel error. This establishes how much changes without an implementation edit. Document any static-region crop/exclusion and its reason; inspect excluded motion separately. A noise baseline explains irreducible variation and never excuses missing content or wrong behavior.

Independent loops and randomized effects cannot be judged by a single frame. Capture a comparable phase where feasible; compare sequence, duration, easing, bounds and scroll mapping independently. Reduced motion provides useful static evidence but does not verify normal-motion behavior.

## Matrix

| Coverage | Required evidence |
|---|---|
| Desktop, tablet, mobile | top, every section, footer; default and meaningful active/open states |
| Short desktop, e.g. 1500×740 and 1500×600 | full sticky card titles/descriptions, track start/middle/end, letter opening |
| Narrow mobile, e.g. 320px | no unintended document overflow; all controls/content reachable |
| Responsive thresholds | just below/above observed layout changes; expanded content resized across them |
| Motion | scrolling down/up, scene entry/exit, mid-scroll effects, hover/focus, offscreen/hidden pause |
| Reduced motion | initial preference plus preference change where supported; legible content, still imagery, stopped canvas/video/loops |
| Keyboard/touch | focus-visible, menu dismissal and focus return, tab keys per control pattern, accordions and letter activation |

Apply the matrix only to the selected scope. Single-section coverage substitutes that section's capture/state set plus host regressions for “top, every section, footer.” Short-height sticky, scene and input checks apply when those features exist. Missing irrelevant controls are not blockers.

Add controls actually present. Example: menu open/closed, carousel selection and pause, pricing and feedback tabs, exclusive FAQs, design/code switch, active process step and booking destination. Do not add irrelevant widgets or invent unseen touch behavior.

Record simple geometric tolerances before calibration, using CSS pixels: major rail/section boundaries, headline position/width, image bounds and line breaks. Choose tolerances appropriate to the requested fidelity and font rasterization. Require visual review even when geometry passes. A single aggregate image metric or equal section heights cannot excuse a wrong asset, unreadable code, broken letter or abrupt fade.

## Discrepancy ledger

Use the existing project carrier for progress. Keep comparison evidence in docs; link it from the carrier. A small table is sufficient:

`ID | viewport/state | reference capture | local capture | mismatch | cause/fix | result`

Statuses: observed, fixing, verified, owner-accepted difference, blocked/unverified. Accepted differences require actual user agreement; a timeout is not agreement. Label inference when the source state cannot be inspected.

## Diagnostic pixel helper

`compare_screenshots.py` compares decoded RGB captures, or RGBA captures only with a supplied common matte. Reports:

- Mean absolute RGB channel difference, scale 0–255.
- Fraction of pixels whose maximum channel difference exceeds the supplied threshold (default 16). This is a changed-pixel fraction, not a fidelity percentage.
- Exact input hashes, dimensions, threshold and crop.

For independently positioned sections, pass both `--reference-box` and `--local-box`. Full screenshot sizes may differ; crop sizes must match. The original dimensions and both bounds remain in JSON. This normalizes section origin only, not scale, viewport, content width or integration spacing. `--crop` remains the same-rectangle mode and cannot be combined with paired bounds.

Outputs: compared-size side-by-side, 50/50 overlay, difference image amplified 4×, and JSON. Animated input files are rejected; capture explicit comparable static frames instead. No perceptual score, registration, automatic masking or pass/fail judgment. Text antialiasing and dynamic frames can dominate error; inspect the outputs and recorded state. Cropping must be disclosed rather than silently excluding difficult sections.

## Regression cases from earlier recreations

- A principles track passed width checks while descriptions fell below a short screen. Test height constraints and the whole track, not just its first card.
- An envelope passed initial activation but became clipped/overlapped after responsive changes. Resize its open state and inspect focus/reading flow.
- Re-encoding transparent video produced a black rectangle. Verify decoded alpha and its appearance on the page, not just file metadata or byte savings.
- Replacement gradients, initials and concept artwork weakened an approved design. Preserve intentional detail during adaptation; choose owner-authorized higher-quality assets and compare all placements.
- Fades, oversized crops and screenshot-frame ratios remained visibly wrong after other checks passed. Inspect start/middle/end masks, crop origin, scale and frame fit together.
- Rebuilding removed a served export folder and caused cached failed assets. Keep the preview available, publish assets before HTML, then verify fresh requests.
- Imported fragments and a whole-site stylesheet got an early match but left portability debt. Native sections and documented config must pass the same comparison matrix.
