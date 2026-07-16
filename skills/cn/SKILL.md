---
name: cn
description: >
  Translate the immediately preceding assistant response into Chinese.
  Retain all professional/technical terms in English (e.g. Design Systems,
  ROI, API, TypeScript, Server Actions). Set language to Chinese for all
  subsequent responses in this session until /en is invoked.
  Trigger when user types "/cn" alone or at the end of a message.
---

**Immediate action:** Translate the most recent assistant response in this conversation into Chinese. Do not summarize or shorten — output the full Chinese equivalent, preserving all code blocks, formatting, and technical terms in English exactly as they appeared.

**Persistence:** After translating, continue responding in Chinese for every subsequent message until the user types `/en`.

## Rules

- Translate prose, headings, bullet text, inline explanations.
- Leave unchanged: code blocks, variable names, file paths, CLI commands, professional terms (API, TypeScript, ORM, ROI, Design System, etc.), brand names, tool names.
- Use Simplified Chinese (simplified characters, Mainland standard).
- Do not add any meta-commentary about the translation itself — just output the translated content.
- If the previous response was already in Chinese, acknowledge and continue in Chinese.

## Example

Previous response (English):
> The issue is in your `auth.ts` middleware. The token expiry check uses `<` instead of `<=`, which rejects tokens at the exact expiry boundary.

After `/cn`:
> 问题出在你的 `auth.ts` middleware 中。token 过期检查使用的是 `<` 而非 `<=`，导致恰好在过期边界的 token 会被拒绝。
