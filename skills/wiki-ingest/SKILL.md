---
name: wiki-ingest
description: Digest content into the Wiki knowledge system — source files, inbox items, or session thoughts become organic concept pages with full cross-references. Use when user says "add to wiki", "ingest", "wiki ingest", "capture this to wiki", drops new files in raw/{domain}/sources/, or shares facts/thoughts/feelings to preserve as knowledge.
---

# Wiki Ingest

Full digestion engine for a local Karpathy-style LLM wiki. Content goes in as raw input; it comes out as organic concept pages with cross-references, manifests, and changelog entries.

Verification script: `wiki-health.sh` in this skill's folder — run after any ingest to confirm integrity. Pass the wiki root as its first argument; with no argument it assumes the skill is installed at `<wiki>/.claude/skills/wiki-ingest/` or `<wiki>/.agents/skills/wiki-ingest/`.

`{wiki}` below means the wiki root: the project root when the skill is installed in the wiki project, or the wiki folder the project's instructions name.

## Prerequisites

This skill runs an existing wiki; it does not define one. Before the first ingest, confirm `{wiki}` contains:

| Path | Must define |
|---|---|
| `CLAUDE.md` (or `AGENTS.md`) | The concept page template (frontmatter: `confidence`, `status`, `updated`, `related`), the confidence heuristic table, the language convention, and the numbered Ingest Workflow |
| `sources.md` | Top-level source manifest |
| `protected-terminology.md` | Terms that must never be genericized |
| `concepts/{domain}/` | Concept pages, one folder per domain |
| `raw/{domain}/sources/`, `raw/{domain}/inbox/`, `raw/{domain}/index.md` | Raw inputs and the per-domain source index |
| `logs/changelog.md` | Ingest changelog, newest `## ` entry first |

If any of these is missing, stop and tell the user which ones. Offer to scaffold minimal versions, and write them only after the user agrees to the template, confidence levels and language convention. Never invent them mid-ingest.

## Before You Start

Load these files (Tier 1 — every ingest, no exceptions):

```bash
# Always read these first
{wiki}/CLAUDE.md
{wiki}/sources.md
{wiki}/protected-terminology.md
```

Then load the target domain's index:

```bash
{wiki}/raw/{domain}/index.md
```

If the domain has project instructions, read those before source files — they contain protected terminology, routing categories, and analytical frameworks that shape extraction:

```bash
{wiki}/raw/{domain}/project-instructions*.md
```

Do NOT pre-load all concept pages. Read them on-demand when checking for collisions or adding back-links (Tiered Reading Strategy in CLAUDE.md).

## Pipeline short-circuits (check FIRST)

Before mode detection: if the input matches a **dedicated pipeline skill** (in my system: recurring photo-log pipelines with their own intake questionnaires and SOAP-format log entries), this is NOT a generic wiki ingest. Stop and follow that pipeline skill instead — it archives the inputs, runs its structured intake, writes to its own log SSOT, and cascades the Wiki itself. Do not fall through to Mode A/C and treat pipeline inputs as raw source files. Add a short-circuit paragraph here for each pipeline skill you build on top of the wiki.

## Mode Detection

Determine mode from user input. **Always announce the selected mode before doing any file reads or writes:**

> **Mode [X]: [Name]** — [one-line reason this mode was selected, e.g. "user said 'add to wiki' with session content, no source files dropped"]

If the trigger is ambiguous between two modes, ask before proceeding:

> "This looks like [Mode X] or [Mode Y] — which did you intend?"

Never silently pick a mode.

---

## Pre-Write Check

Run this after reading all source/inbox/session content, before creating or modifying any files. Proceed silently unless one of the triggers below fires. When a trigger fires, pause and surface the issue using the structured format below — do not write anything until the user responds.

**Trigger conditions:**

| ID | Trigger | Threshold |
|---|---|---|
| **a** | Cross-domain split | Source content maps to 2+ domains with no clear majority home (neither domain has >60% of concepts) |
| **b** | Concept collision | New content overlaps substantially with an existing concept page — same definition space, same domain, >50% content overlap — merge vs. keep separate is genuinely unclear |
| **c** | High concept count | Single source file yields 8+ distinct concepts |
| **d** | Contradiction detected | New content directly contradicts a claim in an existing concept page |
| **e** | Confidence ambiguity | Source type doesn't clearly map to any entry in the confidence heuristic table (CLAUDE.md) |

**Interrupt message format** (three lines max):

```
⚠ [Trigger type]: [What I found — specific, not generic].
Recommended: [Claude's call and reasoning in one sentence].
Proceed, redirect, or adjust?
```

Multiple triggers fire in a single message — list each as its own `⚠` block, then ask once.

---

### Mode A: Source File Ingest

**Trigger:** "ingest {domain}", "I dropped files in raw/{domain}/sources/", or health check shows unindexed source files.

**Detect new files:**

```bash
# Compare index.md against actual files to find unprocessed sources
bash <skill-dir>/wiki-health.sh {wiki} | sed -n '/^## Unindexed/,/^$/p'
```

**Run Pre-Write Check after reading, before writing anything.**

**Process (follows {wiki}/CLAUDE.md Ingest Workflow steps 1-8):**

1. Read `raw/{domain}/project-instructions*.md` first — extract protected terminology, routing categories, analytical frameworks
2. Read each unprocessed source file **completely** — do not skim
3. Identify discrete concepts (each gets its own page). A "concept" has: a name, a function (what it DOES), and either mechanism or application
4. For each concept:
   - `grep -rl "{slug}" {wiki}/concepts/{domain}/` — check for existing page
   - **Existing:** read it, merge new information, update `updated:` date
   - **New:** create using concept page template from CLAUDE.md
   - Assign `confidence:` per source-type heuristic (CLAUDE.md has the full table)
   - **Contradiction scan:** grep existing pages in same domain for conflicting claims. Flag in changelog; do not auto-resolve
5. Ensure bidirectional links — if A references B, open B and add back-link to A
6. Update `raw/{domain}/index.md` — add row per file with concepts extracted and date. For boundary files spanning domains, add spillover note
7. Update `{wiki}/sources.md` top-level manifest
8. Append changelog entry to `{wiki}/logs/changelog.md`

**Boundary source files:** A source spanning multiple domains stays intact in `raw/`. Split at the concept layer — each concept goes to its natural home domain. Add spillover notes to both domains' index.md files.

**Report when done:**
- Concepts created (count + names)
- Concepts updated (count + names)
- Back-links added (count)
- Contradictions flagged (if any)
- Run health check to confirm

---

### Mode B: Inbox Promotion

**Trigger:** "triage inbox", "promote inbox items", or health check shows pending inbox items.

**Run Pre-Write Check after reading inbox items, before writing anything.**

**Process (follows Audit Step 0 in CLAUDE.md):**

1. List pending: `grep -rl "status: inbox" {wiki}/raw/{domain}/inbox/`
2. Read each inbox file. For each item, decide:
   - **Updates existing concept** → read the concept page, merge, set inbox `status: archived`
   - **New standalone concept** → create concept page, set inbox `status: promoted`
   - **Stale/superseded** → set inbox `status: archived` with note
3. If inbox item's `confidence` field is `low` but the user has since confirmed the concept in practice → upgrade to `medium`
4. Same post-processing as Mode A: bidirectional links, manifest updates, changelog

---

### Mode C: Session Capture → Direct Digest

**Trigger:** User shares a thought, feeling, fact, data point, or observation in conversation and says "add to wiki" or equivalent. This is the "just typing and ask you to add in" path.

**Key distinction from `/to-wiki`** (a companion skill in my system, not shipped in this repo): `/to-wiki` extracts from structured grill-me sessions and writes inbox files for later promotion. Mode C digests immediately — the content becomes an organic part of the wiki, not an inbox item waiting for triage.

**NEVER write inbox files in Mode C when content has enough substance.** Collision hits mean the concept pages already exist — open them and update directly. Writing to inbox/ here creates the exact two-pass problem Mode C exists to prevent. The only valid inbox write in Mode C is the "No" branch below (offhand observation, <100 words of extractable material) — and even then, tell the user explicitly: "Parked to inbox — not enough substance yet for a concept page."

**Run Pre-Write Check after routing decisions below, before writing anything.**

**Routing decision tree:**

1. **Is there enough substance for a concept page?** (Has a clear definition + at least mechanism OR application content, minimum ~100 words of extractable material)
   - **Yes** → Create or update concept page directly. Do not touch inbox/. If collisions exist, that's a direct merge, not a stage.
   - **No** → Write to `raw/{domain}/inbox/` as inbox capture for later enrichment. Tell user it's parked for now.

2. **Does it map to an existing concept?**
   - `grep -rl` across `{wiki}/concepts/` for matching terms
   - **Yes** → Update the existing page (merge into appropriate section, bump `updated:` date)
   - **No** → Create new concept page

3. **Which domain?**
   - If obvious from content → route directly
   - If ambiguous → ask user: "This could be {domain-a} or {domain-b}. Which home?"

**Confidence assignment for session captures:**
- Objective numeric data (measurements, dates, scores) → `max`
- Personal context info (history, relationships, preferences) → `high`
- Analytical conclusions from the conversation → `medium`
- Offhand observation or untested idea → `low` (→ inbox, not concept page)

**Same post-processing:** bidirectional links, manifests, changelog.

---

### Mode D: Targeted Concept Update

**Trigger:** "update {concept-name}", or user provides new information that clearly maps to one specific existing concept.

**Process:**

1. Find: `grep -rl "{concept}" {wiki}/concepts/`
2. Read the existing page completely
3. Merge new information into the right section:
   - New causal explanation → Mechanism
   - New SOP/protocol step → Application
   - New related concept → Cross-References
   - Corrected fact → Definition (note what changed in changelog)
4. Update `updated:` date in frontmatter
5. **Confidence upgrade:** if the user explicitly confirmed an AI-derived conclusion matches experience → `medium` → `high` immediately
6. Bidirectional links if new cross-references emerged
7. Changelog entry

---

## Post-Ingest Verification

After every ingest operation, run:

```bash
bash <skill-dir>/wiki-health.sh {wiki}
```

Checks: page counts, pending inbox, frontmatter completeness, bidirectional links, under-length pages, unindexed sources, recent changelog.

Address any issues the health check surfaces before reporting done.

## Rules (non-negotiable — from {wiki}/CLAUDE.md)

- **Follow the wiki's language convention** from `{wiki}/CLAUDE.md`. (Mine: Chinese body text, English for technical/professional terms.)
- **Preserve exact terminology** from `protected-terminology.md`. Never genericize a coined term into a plain-language paraphrase.
- **Max 800 words, min 100 words** per concept page. Split if over, merge if under.
- **Related links are bidirectional.** A→B means B must also link A.
- **Every ingest ends with a changelog entry.** No exceptions.
- **One concept, one home domain.** Cross-domain relevance = `related:` links with relative paths, not duplicate pages.
- **Confidence metadata governs output framing** (see CLAUDE.md for the full table: max/high/medium/low/very_low).
- **Concept page template** is defined in {wiki}/CLAUDE.md. Use it exactly — frontmatter fields, section order, linking format.
