# Question Patterns

How to pick the right input control for each question the user provides.

## The decision tree

1. **Is this a choice between 2 explicit options?** → Binary radio cards (Pattern A)
2. **Is this a choice between 3–4 explicit options?** → Stacked radio cards (Pattern B)
3. **Can multiple answers apply simultaneously?** → Checkboxes (Pattern C)
4. **Is this an open description or explanation?** → Textarea (Pattern D)
5. **Does this choice reference external sites/images?** → Any pattern above + reference preview cards (Pattern E, combines with A–C)

## Pattern A — Binary choice (A vs B)

Use when the question has exactly 2 options.

**Example question**: "Layout style — bold or constrained?"

Render as two side-by-side cards. On mobile they stack.

```html
<div class="q-options q-options--binary">
  <label class="q-option">
    <input type="radio" name="q_layout" value="bold" />
    <span class="q-option-label">Bold</span>
    <span class="q-option-sublabel">More impressive, more visual</span>
  </label>
  <label class="q-option">
    <input type="radio" name="q_layout" value="constrained" />
    <span class="q-option-label">Constrained</span>
    <span class="q-option-sublabel">More premium, more restrained</span>
  </label>
</div>
```

Each option gets a `q-option-sublabel` — a one-liner from us that helps the client understand what "bold" vs "constrained" actually means. Don't leave sublabels empty; if the user didn't provide one, infer the clearest possible distinction from context.

## Pattern B — Multi-choice (3–4 options)

Use when there are 3+ discrete options.

**Example question**: "Color scheme — dark, light, or mixed?"

Render as stacked cards (vertical list) for clearer comparison.

```html
<div class="q-options q-options--stacked">
  <label class="q-option">
    <input type="radio" name="q_color" value="dark" />
    <span class="q-option-label">Dark mode</span>
    <span class="q-option-sublabel">Pure black or very dark backgrounds. Premium, cinematic.</span>
  </label>
  <label class="q-option">
    <input type="radio" name="q_color" value="light" />
    <span class="q-option-label">Light mode</span>
    <span class="q-option-sublabel">White/off-white backgrounds. Clean, open, approachable.</span>
  </label>
  <label class="q-option">
    <input type="radio" name="q_color" value="mixed" />
    <span class="q-option-label">Mixed</span>
    <span class="q-option-sublabel">Alternating sections — dark hero, light content, etc.</span>
  </label>
</div>
```

## Pattern C — Multi-select (pick any)

Use when the client can legitimately pick more than one answer.

**Example question**: "Which of these features do you want?"

```html
<div class="q-options q-options--stacked">
  <label class="q-option">
    <input type="checkbox" name="q_features" value="blog" />
    <span class="q-option-label">Blog / News section</span>
  </label>
  <label class="q-option">
    <input type="checkbox" name="q_features" value="cms" />
    <span class="q-option-label">CMS-managed content</span>
  </label>
  <!-- etc -->
</div>
```

Note: Formspree handles multi-value fields by sending them as repeated form fields. It comes through in the email as a comma-joined list.

## Pattern D — Open-ended textarea

Use when there's no set of predefined answers — the client needs to describe or explain.

**Example question**: "What are your 3 core brand values?"

```html
<div class="q-textarea-wrap">
  <textarea
    name="q_values"
    rows="4"
    placeholder="e.g., precision, trust, growth — 3–5 words or short phrases"
  ></textarea>
</div>
```

Always include a `placeholder` with a concrete example. Clients don't fill in vague textareas. They fill in ones that show them what "good" looks like.

## Pattern E — Reference-linked choice

Use when the choice is anchored to external sites/examples.

**Example**: Victor's design direction form asks about layout (bold vs constrained) and provides 4 reference Framer sites.

Render one set of reference cards **once**, grouped with the relevant question (or the first of a related group). Each card uses the microlink screenshot embed:

```html
<div class="q-references">
  <p class="q-references-label">References we've discussed:</p>
  <div class="q-references-grid">
    <a class="ref-card" href="https://example-reference-site.com/" target="_blank" rel="noopener noreferrer">
      <img
        src="https://api.microlink.io/?url=https%3A%2F%2Fexample-reference-site.com%2F&screenshot=true&embed=screenshot.url&viewport.width=1280&viewport.height=720&overlay.browser=dark"
        alt="Preview of example-reference-site.com"
        loading="lazy"
      />
      <span class="ref-card-caption">① Current staging — bold, abstract + image mixed, sans serif</span>
    </a>
    <!-- more cards -->
  </div>
</div>
```

Caption tips:
- Number them (①②③④) so the client can cross-reference them in textarea answers
- One line max — this is a thumbnail caption, not an essay
- Use the user's own descriptor words verbatim where possible

## General rules

- **Default to radio, not dropdowns.** Dropdowns hide options. Forms like this live or die on options being visible at a glance.
- **Every question gets a number.** `Q1`, `Q2`, etc. — numbered in the order the user provides them.
- **Required by default.** Every question is required unless the user says otherwise. Mark with `required` attribute on the input (or on one radio of a group).
- **Name attributes must be unique and snake_case.** Use `q_color`, `q_layout`, etc. — not `question-1`. This is what Formspree names the fields in the email, so the name should read as intent, not position.
- **One "Anything else?" textarea at the end.** Always include a final open textarea named `q_other_notes` so the client can add anything the structured questions missed.
