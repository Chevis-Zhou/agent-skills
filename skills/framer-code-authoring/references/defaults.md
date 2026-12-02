# Code component defaults

Owning contract for standalone and connected code authoring. Checked 2026-10-19 against [Framer property controls](https://www.framer.com/developers/property-controls). The official page still demonstrates `defaultProps`; do not claim Framer universally rejects it. Property controls initialize canvas inputs, while React runtime fallbacks cover omitted props in code/preview/SSR.

For new function components, use destructured parameter/body defaults and matching `defaultValue` on controls that support it. Do not rely solely on `defaultProps`. Keep values in shared constants inside the single component file so runtime and panel defaults agree. Preserve legacy working components unless changing defaults is required.

`ResponsiveImage` uses a runtime `{src, alt}` fallback; it has no documented `defaultValue` option. Font controls accept a style object as `defaultValue`; spread the resulting object into styles. For objects, merge defaults per field (`{...DEFAULT_OBJECT, ...props.options}`) so partial objects work; destructuring only the parent object does not fill missing children. Apply the same merge to partial image/font objects when their fields are required. Arrays need a runtime fallback too.

Verification: omitted props, partial nested objects, explicit false/zero/empty text, and user-selected values must remain usable. Connected validation additionally checks canvas, preview, and published rendering when that workflow is authorized and available; local evaluation alone does not certify those surfaces.
