---
name: feature-change
description: >
  Implement or refactor a feature in this React/Vite/TypeScript SPA.
  Use when changing pages, feature folders, hooks, services, forms,
  or components.
disable-model-invocation: true
argument-hint: "[goal]"
---

# Feature Change

Read these before planning:
- [references/features.md](references/features.md)
- [references/app.md](references/app.md) when routing/providers/pages are touched
- [references/styling.md](references/styling.md) for TSX/UI edits
- [references/testing.md](references/testing.md) when a critical flow changes

Task: $ARGUMENTS

Process:
1. Read relevant files first.
2. Propose the smallest compliant change.
3. Keep business logic in hooks/services/pure utils, not large UI components.
4. Use only approved dependencies.
5. Update thin smoke tests when important flows changed.
