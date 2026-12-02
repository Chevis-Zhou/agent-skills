# agent-skills

Reusable workflows for coding agents. Start with [`design`](skills/design/SKILL.md) for visual work or browse the catalogue for a specific task.

A skill gives the agent a repeatable process. Its description helps the agent decide when to load it. The rest of the file explains what to do and what to check before finishing.

## Try `design`

Copy the `skills/design/` folder into your project at `.claude/skills/design/` for [Claude Code](https://code.claude.com/docs/en/skills) or `.agents/skills/design/` for [Codex](https://learn.chatgpt.com/docs/build-skills). Open a session in that project and ask for a visual task in your own words.

> Build a one-page website for a neighborhood tool library. Make borrowing a tool the main action, and make the page work well on a phone.

The agent can select the skill from its description. You can also invoke it directly with `/design` in Claude Code or `$design` in Codex. The router can use specialists you already have installed and includes a workflow for each route that works on its own.

### Optional tools and credits

The `design` router is covered by this repo's [MIT license](LICENSE). These upstream tools are linked for separate installation and use under their own terms.

| Tool | Upstream and terms |
|---|---|
| `frontend-design`, `canvas-design` | Anthropic ([frontend-design license](https://github.com/anthropics/skills/blob/main/skills/frontend-design/LICENSE.txt), [canvas-design license](https://github.com/anthropics/skills/blob/main/skills/canvas-design/LICENSE.txt), Apache-2.0). |
| UI/UX Pro Max | NextLevelBuilder ([MIT](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/main/LICENSE)). |
| `motion` | Motion team ([Motion AI Kit install guide and MIT terms](https://motion.dev/docs/ai-kit-install)). |
| Impeccable | Paul Bakaus ([Apache-2.0](https://github.com/pbakaus/impeccable/blob/main/LICENSE)). |
| Framer canvas and CMS | Framer ([MCP setup](https://www.framer.com/help/articles/getting-started-with-framer-mcp/), [MIT plugin source](https://github.com/framer/agent-plugins/blob/main/LICENSE)). Framer account and service terms apply to project access. |
| `framercode` | [Framer code components and overrides](skills/framercode/SKILL.md), included here under MIT. |

## The skills

| Skill | What it does |
|---|---|
| [`design`](skills/design/SKILL.md) | Routes new UI, design review, website copies, static artwork, animation, and Framer requests to the matching workflow. |
| [`copy-website-white-label`](skills/copy-website-white-label/SKILL.md) | Rebuilds a reference website, template or section as editable code at near-perfect UI and interaction fidelity, then white-labels it on request. Fidelity first: capture every width and state, build, compare against paired screenshots, freeze a verified baseline, and only then change the brand. Ships a pixel-diff helper that never rescales. |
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

`caveman` is adapted from [mattpocock/skills](https://github.com/mattpocock/skills) (MIT), where it has since been deprecated. The version here is maintained independently.

## How the system is designed

These are the patterns that took iteration to get right; the skills above are the evidence.

**Trigger-phrase engineering.** A skill's `description` is a routing contract, not documentation. It enumerates the exact phrasings that should fire it — and, just as important, the near-misses that shouldn't ("be brief" is not `caveman`; a purchase question is not general research). Most skill bugs are trigger bugs.

**Routers.** One entry point can choose a workflow based on the request. `capture` routes incoming material by type, and `design` routes visual work by the requested output.

**Order as a guardrail.** `copy-website-white-label` fixes its sequence: match the reference, verify it, freeze it, then adapt. Every change made before the baseline is frozen loses detail that is expensive to recover, so "improvements" wait even when the white-label pass is the real goal.

**Skill chaining.** Skills name their siblings and hand off explicitly — `wiki-ingest` short-circuits to dedicated pipeline skills, `capture` defers to explicit destinations. The alternative (one skill re-implementing another's steps) drifts out of sync within weeks.

**Closed sets.** Wherever the agent could invent structure (a new folder, a new bucket, a new file), the skill declares a closed set and an escape hatch ("ask before creating a fifth"). This is the single biggest defense against agents hallucinating parallel filing systems across stateless sessions.

**Model + effort routing.** `plan-pipeline` tags every phase with the cheapest model that clears the quality bar and an effort level. Mechanical work runs on small models; anything user-facing or heavy-reasoning escalates. Judged on output, not price.

**Config extracted from process.** Personal values (inbox address, brand tokens, endpoints) live in a `references/config.md` the skill reads and writes — the process file stays generic and shareable. That's also what made this repo possible.

## Using these

Copy the whole skill folder to your agent's skills directory. Skills written for a specific host may use commands or tools unique to that host. Check the skill's own instructions for required configuration and tools.

MIT licensed. If you build something on top of one of these, I'd genuinely like to see it — [cheviszhou.com](https://cheviszhou.com).
