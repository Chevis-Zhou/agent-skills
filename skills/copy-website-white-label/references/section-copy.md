# Copy one section into an existing site

This branch replaces full-page inventory and package/release requirements. Preserve the rest of the destination; page-wide inspection is limited to relevant dependencies and regression checks.

## Resolve the boundary and destination

Identify the section from heading, anchor, inspected selector or supplied screenshot. If two sections fit the description, ask one identifying question while inspecting the destination. Record the host route and insertion point; read its scoped instructions and existing components/styles first.

For screenshot-only input, use the visual-only access route in source-platforms.md. Reference coverage is limited to supplied views; unknown source states remain labeled inference. This does not require reconstructing an inaccessible whole page.

Default to retaining the source section's visual structure and behavior. Substitute host content only when requested or clearly implied by supplying it. If the user asks to fit their brand, map typography/color/content explicitly and record intentional differences; exact source pixels are then only the baseline. A request to copy a section does not authorize redesigning the whole site.

Capture its visible boundary and necessary context: source container width/rails, top/bottom spacing, background extending beyond the section, neighboring overlap, ancestor overflow/transforms, sticky offset and scroll travel. Determine whether the requested section includes a sticky scene's whole spacer/track rather than its current visible card. Include that minimal support structure; do not import the rest of the page to make it work.

Before edits, capture the host route's affected area, navigation and neighboring sections at the relevant widths. That is the regression baseline.

**Gate:** section boundary, destination, fidelity/adaptation rule and supporting layout dependencies are resolved.

## Extract and integrate

Use the source-platform branch and section spec. Collect only assets/font weights/CSS/effects required by this section, including mobile variants. A rendered mockup may contain a complete image, not dozens of live controls: preserve that distinction.

Implement a small component using the destination's conventions. Make copy/items/media and callbacks configurable where reuse benefits from it. Document supported item count/aspect ratio and the container assumptions; do not hard-code page Y positions or the source navigation height.

Scope styles to a component root, CSS module or the host's equivalent. Namespace new CSS variables, keyframes, SVG IDs, clip/mask IDs, anchors and ARIA relationships as needed. Shared fonts/animations use existing definitions where equivalent; preserve exact required faces locally/scoped when fidelity needs them. Import minimal dependencies. Keep CSS resets, body overflow, global font changes and whole-page selectors outside the transplant unless an explicitly approved host change requires them.

Scroll progress belongs to the section/its container; use the host scroller, responsive bounds and header offset. Clean up listeners, observers, animation frames and GPU resources on unmount. Mounting twice or navigating away/back must not duplicate handlers, collide IDs, retain a body scroll lock or break focus. Adapt browser-only effects to the host's server/client boundaries.

Use the destination's navigation, link and form conventions. Preserve visible demo behavior without wiring the original site's analytics, credentials, payment or form endpoints. Wire the host's real callbacks only when part of the requested task. Asset reuse does not confer a real testimonial or endorsement.

**Gate:** scoped component works in the host's actual route/container without dependency on the source page/runtime.

## Verify both fidelity and host fit

First compare source and destination section under equivalent viewport/state/container conditions. Use the host's existing Storybook/test/demo route for isolated comparison when available; create a verification-only harness only when necessary within the authorized project. Avoid a new standalone site for one section.

Then verify the real insertion point: narrower/wider parent widths, short screens, preceding/following content, host header overlap, host scroll behavior, responsive transitions, reduced motion, keyboard and touch controls. Intentional host adaptations are listed separately from accidental mismatches.

Capture matching section bounds, not the unrelated page. The pixel helper supports paired bounds:

```sh
python3 <skill-dir>/scripts/compare_screenshots.py source.png host.png \
  --reference-box 40 180 1040 780 --local-box 24 320 1024 920 \
  --out <evidence-dir>/<capture-id>
```

Bounds are screenshot pixels, not CSS px; supply both, with equal crop dimensions. Record each section's document position/outer geometry independently, because crop-origin normalization does not verify that integration spacing is correct. Never force different sizes into equality by stretching a screenshot.

Compare the host baseline after integration. Review unrelated nav, adjacent sections, existing controls, font metrics and horizontal overflow. Test navigation/unmount and repeated mounting when applicable. For a simple static section, do not invent a complex interaction matrix or a new test framework.

**Gate:** the scoped comparison passes or has owner-accepted differences, host regression checks pass, and new resource/console errors are resolved. Deliver changed component/config/assets, location of integration, configurable fields, verified states and remaining differences. Packaging and bank publication stay outside this branch unless requested.
