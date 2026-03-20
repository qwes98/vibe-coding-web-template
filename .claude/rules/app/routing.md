---
paths:
  - "src/app/router/**/*.{ts,tsx}"
  - "src/pages/**/*.{ts,tsx}"
---
# Routing Rules

- Use React Router only.
- Keep route definitions centralized under `src/app/router/`.
- Protected route logic must be explicit and easy to test.
- Avoid hidden redirect behavior.
- Route components should orchestrate pages, not embed infrastructure logic.
- Do not introduce framework-style route loaders/actions from other ecosystems.
