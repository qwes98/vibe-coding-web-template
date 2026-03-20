---
paths:
  - "src/features/**/utils/**/*.ts"
  - "src/features/**/types/**/*.ts"
  - "src/types/**/*.ts"
  - "src/lib/utils/**/*.ts"
---
# Feature Domain Rules

- Keep domain calculations and transformations as pure functions where possible.
- Prefer explicit types.
- Avoid hidden side effects.
- Keep utility files narrowly scoped.
- Do not create giant catch-all utility modules.
- Put feature-specific logic in the owning feature, not in global shared folders.
