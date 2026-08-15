# agent-skills

Skills I wrote for [Claude Code](https://claude.com/claude-code) and use daily. Copy anything — that's the point of publishing them.

A skill is a markdown file that teaches the agent a repeatable process: when to trigger, what steps to take, what output to produce. The value isn't the prose, it's the determinism — the same request takes the same path every time, instead of the agent improvising a new workflow per session.

## The skills

| Skill | What it does |
|---|---|
| [`plan-pipeline`](skills/plan-pipeline/SKILL.md) | Splits big jobs into phased plan files with a recommended model + effort level per phase, then executes one phase per session with state tracking. My core working pattern for anything too large for one context window. |
| [`wiki-ingest`](skills/wiki-ingest/SKILL.md) | Digestion engine for a local knowledge wiki. Raw notes, dropped files, or session conclusions go in; cross-referenced concept pages, manifests, and changelog entries come out. Four modes, detected from the input shape. |
| [`capture`](skills/capture/SKILL.md) | Fast triage for stray input — classify into one of four buckets (draft, todo, client asset, reference), route, append, confirm in one line. Optimized for speed: at most one question, zero restructuring of the content. |
| [`interactive-questionnaire`](skills/interactive-questionnaire/SKILL.md) | Generates a self-contained, branded HTML form clients fill out in-browser — radio cards, live screenshot previews of reference sites, mailto/clipboard submission. No backend. My highest-leverage client-communication tool. |
| [`session-audit`](skills/session-audit/SKILL.md) | End-of-session scan for corrections, preferences, and decisions that should be saved permanently, each routed to the right workspace file. The habit that makes the agent stop repeating mistakes across sessions. |
| [`thread-to-kb`](skills/thread-to-kb/SKILL.md) | Distills the current conversation into a patch against an existing knowledge-base file — add/correct/extend modes, with output format adapted to where the KB lives. |
| [`messy-notes-organizer`](skills/messy-notes-organizer/SKILL.md) | Turns a raw brain dump into two artifacts: a clean outline that preserves the original voice, and a professional summary with action items. |
| [`doc-merge`](skills/doc-merge/SKILL.md) | Merges new research or notes into a living single-source-of-truth document without losing anything the old version knew. |
| [`caveman`](skills/caveman/SKILL.md) | Persistent ultra-compressed chat mode (~75% fewer tokens). Applies to chat only — deliverables stay in normal prose. Trigger discipline is the interesting part: it must NOT fire on generic "be brief" asks. |
| [`cn`](skills/cn/SKILL.md) / [`en`](skills/en/SKILL.md) | Language toggles. `/cn` translates the last response into Chinese (keeping technical terms in English) and switches the session; `/en` switches back. Tiny, used constantly. |
| [`token-session-kickstart`](skills/token-session-kickstart/SKILL.md) | Schedules a one-token remote session to fire exactly when the 5-hour usage window resets, so the next window starts immediately instead of on first manual use. |
| [`framercode`](skills/framercode/SKILL.md) | Production rules for Framer code overrides and components — property controls, createStore state sharing, and the platform constraints that generic React advice gets wrong. |

## The map

These 13 are the shareable core of a 56-skill operation. The full graph — authored and licensed skills flowing through one on-disk source of truth into the runtime that executes them, with the published set called out on the right:

![Vault-graph of the 56-skill operation: two origin clusters (30 authored, 26 installed) feeding a single source-of-truth folder, which deploys to Claude Code and publishes 13 skills to this repo](assets/skills-map.svg)

- **AUTHORED · 30** — written from scratch. The teal ones are published here; the rest run private (client ops, health pipelines, personal records — the process patterns transfer, the configs don't).
- **MATT POCOCK · 26** — engineering skills installed from [mattpocock/skills](https://github.com/mattpocock/skills) and symlinked, so upstream updates keep flowing. They deploy locally but are not republished — this repo only ships what I wrote. (`caveman` is the one hybrid: deprecated upstream, kept frozen and maintained locally since.)
- **PUBLISHED · 13** — the roster on the right. Everything in this repo, MIT, installable as-is.
- **One SSOT, one runtime** — every skill deploys from a single folder to `~/.claude/skills` via hard links (Claude Code's skill picker can't follow symlinks, and hard links propagate an edit by inode). One edit updates the live surface; no copy ever drifts.

The interactive version — hover a node, its neighborhood lights up — lives at [cheviszhou.com/lab/skills-map](https://cheviszhou.com/lab/skills-map).

## How the system is designed

These are the patterns that took iteration to get right; the skills above are the evidence.

**Trigger-phrase engineering.** A skill's `description` is a routing contract, not documentation. It enumerates the exact phrasings that should fire it — and, just as important, the near-misses that shouldn't ("be brief" is not `caveman`; a purchase question is not general research). Most skill bugs are trigger bugs.

**Routers over mega-skills.** Broad domains get a thin router skill that classifies the request and hands off to a specialist (`capture` routes to four stores; my design entry point routes by output medium). Each specialist stays small enough to be predictable.

**Skill chaining.** Skills name their siblings and hand off explicitly — `wiki-ingest` short-circuits to dedicated pipeline skills, `capture` defers to explicit destinations. The alternative (one skill re-implementing another's steps) drifts out of sync within weeks.

**Closed sets.** Wherever the agent could invent structure (a new folder, a new bucket, a new file), the skill declares a closed set and an escape hatch ("ask before creating a fifth"). This is the single biggest defense against agents hallucinating parallel filing systems across stateless sessions.

**Model + effort routing.** `plan-pipeline` tags every phase with the cheapest model that clears the quality bar and an effort level. Mechanical work runs on small models; anything user-facing or heavy-reasoning escalates. Judged on output, not price.

**Config extracted from process.** Personal values (inbox address, brand tokens, endpoints) live in a `references/config.md` the skill reads and writes — the process file stays generic and shareable. That's also what made this repo possible.

## Using these

Drop any skill folder into `~/.claude/skills/` (Claude Code) or register it via your harness's skill mechanism. Skills with a `references/` folder need the whole folder. Anything written as `{placeholder}` or pointing at a config file expects your own values — each skill notes what to adapt.

MIT licensed. If you build something on top of one of these, I'd genuinely like to see it — [cheviszhou.com](https://cheviszhou.com).
