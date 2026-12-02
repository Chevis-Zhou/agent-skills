# Website-copy source review

Checked: **2026-09-30**. Read actual pinned `SKILL.md` files and the linked references; inspected repository metadata, trees, and available licence text. This is source review, not a benchmark: no third-party installation, downloaded script execution, live-site reconstruction, or fidelity/performance test occurred. Conclusions describe written workflows; adoption recommendations are our interpretation.

## respectevery01/agent-skills — website-cloner

Commit: `f53901c026d604af46cf43c7e4327264f23a3ef3`.

[Read source](https://github.com/respectevery01/agent-skills/blob/f53901c026d604af46cf43c7e4327264f23a3ef3/skills/website-cloner/SKILL.md). Useful: one spec per section; exact geometry and computed typography before decoration; classify product mockups as image, DOM, or hybrid; distinguish source evidence from partial findings and guesses. These concepts adapt to a selected section without importing its page. Incompatible: mandatory Astro, full-page reconnaissance, and a static-site mirroring route retaining deployed assets. Mirroring contradicts the goal of removing builder/runtime dependencies when used as the final architecture. Its fixed geometry tolerances do not establish pixel accuracy. [Repository licence](https://github.com/respectevery01/agent-skills/blob/f53901c026d604af46cf43c7e4327264f23a3ef3/LICENSE): MIT, copyright 2026 Jask. **Borrow concepts; import no code.** Source exists in both root and `skills/` paths; this review pins the latter, richer version.

## promptwhisper/clone-any-website-skill — clone-any-website

Commit: `4aa541dba4041ead2885f635d51b9c7d01a5c6f8`.

[Read source](https://github.com/promptwhisper/clone-any-website-skill/blob/4aa541dba4041ead2885f635d51b9c7d01a5c6f8/clone-any-website/SKILL.md) and [DOM reference](https://github.com/promptwhisper/clone-any-website-skill/blob/4aa541dba4041ead2885f635d51b9c7d01a5c6f8/clone-any-website/references/dom-pages.md). Strongest fit: independently verifiable component boundaries; inherited styles and containing-block context recorded with measurements; original bundles used only as behavioral evidence; clean reconstruction in the destination stack; matched viewport/state/media-time comparisons. Scope every inventory and check to the requested section and necessary dependencies. Incompatible: fresh-project framing and mandatory repository verifier/configuration would add dependencies to our existing skill; full rendering/realtime contracts are excessive for ordinary sections. Source says unverified/skipped results cannot pass; this review did not run its verifier. [Repository licence](https://github.com/promptwhisper/clone-any-website-skill/blob/4aa541dba4041ead2885f635d51b9c7d01a5c6f8/LICENSE): MIT, copyright 2026 promptwhisper. **Borrow concepts; import no runner or code.**

## dafangtoubushuai/frontend-site-cloner

Commit: `82c91bb2db7db017c19182d1690a41a74b522d7f`.

[Read source](https://github.com/dafangtoubushuai/frontend-site-cloner/blob/82c91bb2db7db017c19182d1690a41a74b522d7f/SKILL.md). Useful: preserve the existing stack, permit plain HTML/CSS/JS, centralize repeated content, and distinguish implemented, verified, mocked, and blocked interactions. Capture visible gates and continue independent accessible work. Incompatible: whole-site walkthrough, multiple parallel progress files, and placeholder/mock routes as default responses can expand a section-only task or conceal fidelity gaps. Keep only relevant control states; use the project's existing carrier and label substitutions as discrepancies. **Licence unconfirmed:** no licence declaration in the skill, no licence file in the [pinned tree](https://api.github.com/repos/dafangtoubushuai/frontend-site-cloner/git/trees/82c91bb2db7db017c19182d1690a41a74b522d7f?recursive=1), and GitHub licence metadata was null. **Borrow general ideas only; do not copy text or code.**

## luongnv89/skills — website-cloner suite

Commit: `e3c108cdee62e6f539dee27364a82437b745ef57`.

[Read orchestrator](https://github.com/luongnv89/skills/blob/e3c108cdee62e6f539dee27364a82437b745ef57/skills/website-cloner/SKILL.md) and [analyzer](https://github.com/luongnv89/skills/blob/e3c108cdee62e6f539dee27364a82437b745ef57/skills/website-cloner/website-analyzer/SKILL.md). Useful: persist structured findings, carry unavailable measurements as null/error fields, and prevent partial verification from becoming an overall pass. Incompatible: expressly an improved full-site rebuild, fixed Vite/React/shadcn/Tailwind stack, six dependent skills, repeated approval gates, automatic Git synchronization/stashing, and GitHub Pages deployment. Its analyzer labels performance metrics as static-analysis estimates; they are not measured browser performance or visual fidelity. Adopt honest evidence status without importing its audit/scoring pipeline or approvals. [Repository licence](https://github.com/luongnv89/skills/blob/e3c108cdee62e6f539dee27364a82437b745ef57/LICENSE): MIT, copyright 2025 luongnv89; both read skills also declare MIT. **Borrow reporting concepts only; import no code.**

## braxtonROSE4/clone-any-website — clone-website

Commit: `cb08fe2a92d3a8cccf3b891afca83c0351e27352`.

[Read source](https://github.com/braxtonROSE4/clone-any-website/blob/cb08fe2a92d3a8cccf3b891afca83c0351e27352/SKILL.md). Useful: compare identical probes; validate viewport dimensions; capture sticky parent/stacking-context dependencies and complete state cycles; verify font family/weight against actual loaded files. Incompatible: mandatory ego browser with no substitution, Next.js scaffold, raw HTML/runtime mirroring for Framer/Webflow, DOM-count matching, fixed composite score threshold, and runtime-specific prohibitions on post-scroll screenshots. Those caveats describe its own environment; they cannot become universal rules. Metadata claims prior site testing, which we did not reproduce. **Licence unconfirmed:** no licence declaration/file in the [pinned tree](https://api.github.com/repos/braxtonROSE4/clone-any-website/git/trees/cb08fe2a92d3a8cccf3b891afca83c0351e27352?recursive=1); GitHub licence metadata was null. **Borrow general diagnostic ideas only; do not copy text or code.**

## Recommendation and scope inference

Retain our own workflow. Adapt promptwhisper's independent component contract and respectevery01's measured section spec: identify the requested section by URL plus heading/anchor/selector, capture its actual boundaries and states, inventory only required assets/styles and ancestor dependencies, and reconstruct it in the destination's existing stack. This section-only adaptation is our recommendation; none of the reviewed whole-site workflows proves a complete section-only implementation path.

For builder independence, acceptance should require editable semantic source, scoped destination-native styling, local authorized assets, and no source builder runtime. Compare the isolated section in its destination context; document differences caused by the new container, fonts, or scroll owner. Preserve inherited typography, layout constraints, sticky containing blocks, and shared interaction state deliberately. Cropping source markup alone does not satisfy that contract.

No source earns a tested quality ranking here. Written QA procedures and marketing/test claims remain distinct from independently observed results. Licence status above concerns each skill repository, not rights to unrelated reference-site assets. No third-party code or substantial text was imported into this review.

Candidate correction: `tatarco/clone-website-skill` returned 404. The [tatarco repository listing](https://api.github.com/users/tatarco/repos?per_page=100) and checked `tatarco/agent-skills` tree did not locate that skill. Search surfaced the accessible braxtonROSE4 repository used as the fifth source; its API metadata reported no fork parent, so no tatarco authorship or provenance is inferred.
