# Skill Config

Your values used by the skill. Edit these in place when anything changes — the skill reads this file so it never has to ask twice.

## Submission inbox

All form submissions (mailto + clipboard paths) address this inbox:

```
INBOX_EMAIL = you@example.com
```

## Optional Formspree endpoint

If you want true POST submissions instead of mailto, set up Formspree:

```
FORMSPREE_ENDPOINT = REPLACE_ME
```

**Setup instructions (one-time, only if `REPLACE_ME` is still present):**

1. Go to https://formspree.io, sign up with your inbox address
2. Create a new form (free plan is fine — 50 submissions/month)
3. Copy the endpoint URL — looks like `https://formspree.io/f/xabcdefg`
4. Paste it above, replacing `REPLACE_ME`

The first time this skill runs, it prompts for the endpoint if still `REPLACE_ME`, then saves it here so the next run doesn't ask again.

## Email signature (for the draft in Step 4)

Keep short.

```
[Your name]
[Your title] · [Your studio]
you@example.com
```

## Default brand tokens

These go at the top of the HTML template as CSS custom properties. They produce a clean, restrained, agency-grade neutral look — swap for your own brand.

```css
:root {
  --bg:            #fafaf9;
  --bg-subtle:     #f5f5f4;
  --ink:           #0a0a0a;
  --ink-secondary: #525252;
  --ink-muted:     #a3a3a3;
  --border:        #e5e5e5;
  --border-hover:  #a3a3a3;
  --accent:        #5b4ff5;
  --accent-ink:    #ffffff;
  --success:       #16a34a;

  --radius-sm: 6px;
  --radius:    10px;
  --radius-lg: 16px;

  --shadow-xs: 0 1px 2px rgba(0, 0, 0, 0.04);
  --shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.06), 0 1px 2px rgba(0, 0, 0, 0.03);
  --shadow-md: 0 4px 12px rgba(0, 0, 0, 0.06);

  --font-body:    'Geist', ui-sans-serif, system-ui, -apple-system, sans-serif;
  --font-display: 'Geist', ui-sans-serif, system-ui, -apple-system, sans-serif;
  --font-mono:    'Geist Mono', ui-monospace, Menlo, monospace;
}
```

For client-branded forms, override only what changes. Example — indigo-violet client brand:

```css
:root {
  --accent: hsl(256, 60%, 62%);
  --font-display: 'Sora', ui-sans-serif, system-ui, sans-serif;
  --font-body:    'Geist', ui-sans-serif, system-ui, sans-serif;
}
```
