---
name: design
description: >
  Route visual design work to the right workflow. Use when asked to build, restyle,
  or review a page, component, form, or dashboard, create a poster or cover,
  design an interface animation, copy an existing site, or work on a Framer canvas or code component.
  Backend-only and behavior-only changes use the project's normal workflow.
license: MIT
---

# Design

Use the requested output to choose a route. If the user names a specialist, follow that choice. For a mixed task, use each route at the point where it applies. When the work extends a site with its own established design language, that language is the design system; new direction is for new surfaces.

| Request | Route |
|---|---|
| Copy of an existing website, template or section | Use `copy-website-white-label`. The reference is the design system: match it, verify it and freeze a baseline before any brand change. Skip new aesthetic direction, palettes and presets. |
| New web UI | Read nearby screens and project conventions. Before coding, decide what the viewer should notice first, how the layout supports the main action, and which type and color choices fit. Use `frontend-design` when available. Use UI/UX Pro Max if installed and you need a starting palette, type system, or layout. For a dashboard, start with the decision the viewer needs to make, then choose the table or chart that answers it. |
| Existing UI review or polish | Inspect the current screen, reproduce the visible problem, and check the affected viewport and interaction states. Use Impeccable's `detect` command if the project already provides it. Verify findings before editing and keep the existing design system unless the task changes it. |
| Poster, cover, or static artwork | Use `canvas-design` when available. Start with the composition, viewing size, and type hierarchy. Export and inspect the requested image or PDF at its intended size. |
| Interface animation | Use `motion` when available. Decide what the movement communicates, use the project's animation stack, and check interruption and reduced-motion behavior. |
| Framer canvas or CMS | Use the connected Framer tools for the project the user names. Follow Framer's setup guide if a connection is needed. |
| Framer code component or override | Use `framer-code-authoring` when available and check current Framer documentation for the APIs the component uses. |

Use a specialist through the host's skill mechanism or read its `SKILL.md` when the host exposes it as a file. If a specialist is missing, continue with the route above and the project's existing tools. For Framer changes that require a live connection, ask for the project or connection needed to proceed. Keep tool installation and project access under the user's control.

For coded UI, inspect the resulting screen at a wide and narrow viewport when possible. Check the interaction you changed with keyboard input and verify that the primary action remains clear. Report the checks you could run.
