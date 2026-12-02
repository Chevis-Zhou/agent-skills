# Source access and rendering strategy

The rendered reference defines the visual outcome. The source platform determines extraction opportunities, not the destination framework. Record evidence for platform identification; unknown is a valid result and does not block rendered inspection.

| Source/access | Preferred reconstruction route | Completion evidence |
|---|---|---|
| Authorized native repository/component source | Read scoped instructions, source modules, styles, assets and actual running state. Reuse or port the minimal relevant code when licence/task permits. | Component behavior and rendered comparison; source fidelity alone does not prove the final render. |
| Editable Framer project/template | Use available Framer access and owning skill to inspect breakpoints, component variants, assets, effects and overrides; public rendering verifies the result. | Native implementation in the host stack; Framer editor/runtime not required to run it. |
| Published Framer page only | Inspect rendered DOM/computed styles, assets and observed motion. Public visibility does not imply access to editable project source. | Recreated layout and states, local assets; remove generated-class/runtime coupling. |
| Webflow, Wix, Squarespace, WordPress or unknown builder | Inspect rendered outcome; use authorized export/theme/plugin source if actually provided. Extract the scoped dependencies instead of importing a whole exported app. | Equivalent native behavior and responsive layout; builder services isolated/documented. |
| SPA/SSR/custom code without repository access | Wait for hydrated interactive state; inspect layout/styles/media and state transitions using supported browser tools. | Real active states, not initial server/skeleton markup only. |
| Canvas/WebGL/video/embedded experience | Classify which pixels are DOM, image, video or live scene. Inspect sequence/state and source assets/code where available; sample multiple frames. | Correct layer type and behavior. A static picture is an explicit approximation, not an animated scene pass. |
| Supplied screenshot/recording only | Reconstruct the supplied view/sequence; ask for original viewport/DPR if it materially affects comparison. Label inferred type/layout/breakpoints and keep source assets separate from visual guesses. | Match provided visual evidence; validate inferred responsive/input behavior locally without claiming it was observed on the source. |

Use the owner's authorized authenticated source access when supplied. A public-only assumption must not exclude a licensed private project. Source backend/auth/payment behavior is outside a visual/section copy unless the user requests that integration.

For visual-only input, missing live widths/DOM/hover states are unavailable evidence, not an endless inspection task. If exact replication depends on them, identify the specific missing view and request it once while doing independent work. Otherwise state the reconstruction assumption and restrict reference acceptance to supplied views; test host fit at its actual widths. Unknown CSS viewport/DPR permits supplied-image appearance comparison, not a claim of verified source CSS geometry or responsive fidelity. User-requested dynamic behavior still requires implementation and local verification even when its source sequence is inferred.

## Section spec

Use a compact Markdown table or JSON in existing project docs; one record per section and state, not a whole-site source dump. Capture:

- **Identity:** heading/anchor, observed locator, boundary, screenshot paths, viewport/state and timestamp; facts versus inferred values.
- **Geometry:** outer/content/child rects relative to section, grid/flex/gaps, max-width, padding, aspect ratios, clipping, containing block and relevant parent context. Record CSS px separately from screenshot pixels.
- **Typography:** actual rendered font, source/local font face and weight, size/line-height/tracking, text width/line breaks. Verify fallback behavior before changing spacing.
- **Layers:** colors, shadows/borders, SVG viewBox, generated pseudo-elements, overlays, gradients, grain, masks, blend modes, filters, transform origin/perspective and stacking order.
- **Media:** actual loaded asset variant at each viewport, dimensions/aspect/alpha, object-fit/position, source/local path, format/poster/still and entitlement pointer.
- **Behavior:** initial state, action, expected visible/ARIA/URL outcome, keyboard/touch equivalent, reverse action, resize behavior, scroll trigger/range and animation timing. Note normal versus reduced-motion output.
- **Dependencies:** shared fonts/tokens, source-specific containing blocks, scroll root/header offset, optional scene engine, host callbacks and external services. Include implementation choice and unresolved evidence.

Read computed styles of the rendered element and relevant pseudo-elements, not only inline declarations. The rendered image variant can differ from `src`: inspect `currentSrc` plus successful decoding/natural dimensions and the responsive candidates. Record generated images, CSS background/mask URLs and `<video>/<source>` assets too. Fonts and shader parameters often explain differences that margin tuning cannot fix.

Technical references: [computed styles and pseudo-elements](https://developer.mozilla.org/en-US/docs/Web/API/Window/getComputedStyle), [browser-selected image source](https://developer.mozilla.org/en-US/docs/Web/API/HTMLImageElement/currentSrc). Browser evaluation may expose a restricted API subset; these are extraction goals, not permission to bypass tool restrictions.

## Asset and scene decisions

Download the assets required by the selected scope through supported file/asset tools. Preserve an original recoverable copy before optimization and track local rewrites. Resolve relative URLs against their actual page/stylesheet origin; don't assume every background belongs to the homepage URL. Prefer supplied masters where appropriate; compare the variant actually used in the reference. Collect mobile variants only when used, not an entire unrelated asset tree.

Preserve masks/pseudo-elements and crop offsets together. An intentionally oversized screenshot is different from fitting its entire image into a frame. Identify whether typography inside a mockup is raster artwork or live text before reconstructing it.

For continuous scenes, describe inputs and mapping: elapsed time, scroll progress, pointer/focus or selected state; bounds/camera, speeds/easing and visible start/mid/end outcomes. Use an equivalent local engine when appropriate and available; keep shader/scene code separate from page layout. Rebuild the interactive scene rather than flattening it to an image. If unavailable source/rendering access makes a faithful scene unresolved, state the exact missing behavior and continue independent work.

Record external embeds as a dependency decision. A retained approved service integration is intentional; iframe-ing the source website to simulate ownership is not a native code recreation. Do not turn absent backend source into a fabricated working service.
