---
name: ui-polish
description: >
  Polish UI within Tailwind-only constraints after features are
  stable. Clarify loading/error/empty/success states, extract
  reusable primitives only when repetition is real.
disable-model-invocation: true
argument-hint: "[target page or component]"
---

# UI Polish

Read these first:
- [references/styling.md](references/styling.md)
- [references/features.md](references/features.md)

Task: $ARGUMENTS

Process:
1. Read the target component/page files.
2. Check all UI states: loading, error, empty, success.
3. Apply Tailwind-only styling improvements.
4. Extract reusable primitives ONLY when repetition is real.
5. Do not add new dependencies or CSS-in-JS.
6. Keep changes minimal and focused on the target.
