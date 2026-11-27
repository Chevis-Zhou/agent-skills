# Skill Config

Your values used by the skill. Edit these in place when anything changes — the skill reads this file so it never has to ask twice.

## Submission inbox

All form submissions (mailto + clipboard paths) address this inbox:

```
INBOX_EMAIL = you@example.com
```

## Footer brand

Shown in the form footer (removed for white-label forms).

```
STUDIO_NAME = REPLACE_ME
SITE_URL    = REPLACE_ME
```

## Optional Formspree endpoint

The default template submits by mailto and clipboard and does not use this value. Set it only if you want true POST submissions instead, and ask the agent to wire the form to it:

```
FORMSPREE_ENDPOINT = REPLACE_ME
```

**Setup instructions (one-time, only if `REPLACE_ME` is still present):**

1. Go to https://formspree.io, sign up with your inbox address
2. Create a new form (free plan is fine — 50 submissions/month)
3. Copy the endpoint URL — looks like `https://formspree.io/f/xabcdefg`
4. Paste it above, replacing `REPLACE_ME`

Leave it as `REPLACE_ME` if you use the default mailto flow.

## Email signature (for the draft in Step 4)

Keep short.

```
[Your name]
[Your title] · [Your studio]
you@example.com
```

## Default brand tokens

These match the `:root` block at the top of `html-template.html`. They produce a clean, restrained neutral look with the house-blue accent — swap for your own brand by editing both places.

```css
:root {
  --bg:            #fafaf9;
  --bg-subtle:     #f5f5f4;
  --bg-card:       #ffffff;
  --ink:           #0a0a0a;
  --ink-secondary: #525252;
  --ink-muted:     #a3a3a3;
  --border:        #e5e5e5;
  --border-hover:  #a3a3a3;
  --accent:        #2563eb;
  --accent-soft:   rgba(37, 99, 235, 0.08);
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
