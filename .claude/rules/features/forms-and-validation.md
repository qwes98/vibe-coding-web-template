---
paths:
  - "src/features/**/schema/**/*.{ts,tsx}"
  - "src/features/**/components/**/*Form*.tsx"
  - "src/components/forms/**/*.{ts,tsx}"
  - "src/schemas/**/*.{ts,tsx}"
---
# Forms and Validation Rules

- Use `react-hook-form` for form state.
- Use `zod` for validation.
- Use `@hookform/resolvers/zod` for integration.
- Keep validation explicit and schema-driven.
- Reuse schemas when it improves clarity and consistency.
- Do not add alternative form or validation libraries.
