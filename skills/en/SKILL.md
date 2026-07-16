---
name: en
description: >
  Translate the immediately preceding assistant response into English, or
  switch ongoing output back to English if the session is currently in
  Chinese mode. Trigger when user types "/en" alone or at the end of a message.
---

**Immediate action:** If the most recent assistant response was in Chinese (or another non-English language), translate it into English in full, preserving all code blocks, formatting, and technical terms exactly as they appeared.

If the most recent response was already in English, simply acknowledge and confirm English mode is active.

**Persistence:** After responding, continue in English for all subsequent messages in this session.

## Rules

- Translate prose, headings, bullet text, inline explanations.
- Leave unchanged: code blocks, variable names, file paths, CLI commands, brand names, tool names.
- Do not add any meta-commentary about the translation itself — just output the translated content.
- If already in English, a one-line confirmation is sufficient: "English mode active."
