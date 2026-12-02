<!-- Defaults contract: read defaults.md for canvas vs runtime fallbacks. -->
# Framer Property Controls — Full Reference

Property controls expose component props in Framer's right-hand UI panel. Import them with:

```tsx
import { addPropertyControls, ControlType } from "framer"
```

Call `addPropertyControls(ComponentName, { ... })` after the component definition.

---

## Table of Contents

1. [String](#string)
2. [Number](#number)
3. [Boolean](#boolean)
4. [Color](#color)
5. [Enum](#enum)
6. [Image](#image)
7. [File](#file)
8. [Array](#array)
9. [Object](#object)
10. [Transition](#transition)
11. [Font (Extended)](#font-extended)

---

## String

Plain text input. Value arrives as a `string` prop.

```tsx
text: {
    type: ControlType.String,
    defaultValue: "Hello World",
    placeholder: "Type something…",
}
```

---

## Number

Numeric input. Can display as a range slider or stepper.

```tsx
rotation: {
    type: ControlType.Number,
    defaultValue: 0,
    min: 0,
    max: 360,
    unit: "deg",    // optional display unit
    step: 0.1,      // increment step
    displayStepper: true,  // show +/- buttons instead of slider
}
```

---

## Boolean

On/off toggle. Value arrives as `boolean`.

```tsx
showText: {
    type: ControlType.Boolean,
    title: "Show Text",
    defaultValue: true,
    enabledTitle: "On",     // label when true
    disabledTitle: "Off",   // label when false
}
```

---

## Color

Color picker. Value arrives as a `string` (hex/rgba).

```tsx
background: {
    type: ControlType.Color,
    defaultValue: "#fff",
}
```

---

## Enum

Dropdown or segmented control from a list of options. Each value must be unique.

```tsx
value: {
    type: ControlType.Enum,
    defaultValue: "a",
    displaySegmentedControl: true,  // false = dropdown
    options: ["a", "b", "c"],
    optionTitles: ["Option A", "Option B", "Option C"],
}
```

---

## Image

Use `ControlType.ResponsiveImage` for new code; it supplies `{src, srcSet, alt}`. Legacy `ControlType.Image` supplies a URL string and is deprecated.

```tsx
image: {
    type: ControlType.ResponsiveImage,
}
```

Provide a runtime image fallback as described in `defaults.md`, then render `<img src={image.src} srcSet={image.srcSet} alt={image.alt} />`. This control has no documented `defaultValue`.

---

## File

File picker with type filtering. Value arrives as a URL `string`.

```tsx
filepath: {
    type: ControlType.File,
    allowedFileTypes: ["mov", "mp4"],
}
```

---

## Array

Repeatable list of a single control type. Value arrives as an array.

```tsx
images: {
    type: ControlType.Array,
    control: {
        type: ControlType.ResponsiveImage,
    },
    maxCount: 5,
}
```

Use `const images = props.images ?? []` at runtime, then `images.map(image => <img src={image.src} srcSet={image.srcSet} alt={image.alt} />)`. Set the array control’s `defaultValue` to the matching image-object list when an initial item is needed.

---

## Object

Groups multiple controls under one expandable section. Value arrives as an object.

```tsx
myObject: {
    type: ControlType.Object,
    controls: {
        opacity: { type: ControlType.Number },
        tint: { type: ControlType.Color },
    },
}
```

Usage: `props.myObject.opacity`, `props.myObject.tint`

Runtime defaults must merge partial objects; use matching control defaults:
```tsx
const DEFAULT_OBJECT = { opacity: 1, tint: "#09F" }
// Inside the component:
const myObject = { ...DEFAULT_OBJECT, ...props.myObject }
// On ControlType.Object: defaultValue: DEFAULT_OBJECT
```

---

## Transition

Edits Framer Motion transition options (duration, easing, spring physics) via the UI.

```tsx
transition: {
    type: ControlType.Transition,
}
```

Usage: `<motion.div animate={{ scale: 2 }} transition={props.transition} />`

Default: `{ duration: 0.5 }`

---

## Font (Extended)

**⚠️ CRITICAL**: This is the most error-prone control. Read carefully.

Provides full font customization (family, size, weight, line height, spacing).

```tsx
font: {
    type: ControlType.Font,
    title: "Font",
    controls: "extended",
}
```

### How to apply font props

**CORRECT** — spread the entire `font` object into the style:

```tsx
const { font, text } = props
return <div style={{ ...font }}>{text}</div>
```

**WRONG** — destructuring individual properties will silently fail:

```tsx
// ❌ This does NOT work in Framer
return <div style={{ fontFamily: props.font.family, fontSize: props.font.size }}>
```

### Runtime and panel defaults for font

Use the documented font control default fields (`textAlign`, `fontSize`, `letterSpacing`, `lineHeight`, and `variant` for sans-serif). Keep any runtime CSS `fontFamily` fallback separate from the panel default; the control's font picker selects the family. See [Framer property controls](https://www.framer.com/developers/property-controls#font-controltype-font).

```tsx
const DEFAULT_FONT = { fontSize: 16, lineHeight: "1.5em" }
// Inside the component:
const font = { ...DEFAULT_FONT, ...props.font }
// On ControlType.Font: defaultValue: DEFAULT_FONT
```

### Full example

```tsx
import { addPropertyControls, ControlType } from "framer"
import { motion } from "framer-motion"

const DEFAULT_FONT = { fontSize: 16, lineHeight: "1.5em" }

/**
 * @framerDisableUnlink
 * @framerIntrinsicWidth 300
 * @framerIntrinsicHeight 50
 * @framerSupportedLayoutWidth any
 * @framerSupportedLayoutHeight any
 */
export default function StyledText(props) {
    const { text = "Sample Text", textColor = "#000", style } = props
    const font = { ...DEFAULT_FONT, ...props.font }

    return (
        <motion.div style={{ ...style, color: textColor, ...font }}>
            {text}
        </motion.div>
    )
}

addPropertyControls(StyledText, {
    text: { type: ControlType.String, title: "Text", defaultValue: "Sample Text" },
    font: {
        type: ControlType.Font,
        title: "Font",
        controls: "extended",
        defaultValue: DEFAULT_FONT,
    },
    textColor: {
        type: ControlType.Color,
        title: "Text Color",
        defaultValue: "#000",
    },
})
```
