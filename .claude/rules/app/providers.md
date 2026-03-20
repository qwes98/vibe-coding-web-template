---
paths:
  - "src/app/providers/**/*.{ts,tsx}"
  - "src/contexts/**/*.{ts,tsx}"
  - "src/reducers/**/*.{ts,tsx}"
---
# Provider and State Rules

- Use the simplest valid state mechanism.
- Prefer local state first, then lifted state, then `useReducer`, then Context + reducer.
- Do not use Context as a global dumping ground.
- Split contexts by domain when needed.
- Keep reducers pure.
- Move reusable business logic out of reducers into pure functions when helpful.
