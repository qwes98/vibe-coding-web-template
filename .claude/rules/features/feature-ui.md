---
paths:
  - "src/features/**/components/**/*.tsx"
  - "src/components/ui/**/*.tsx"
  - "src/components/layout/**/*.tsx"
  - "src/components/forms/**/*.tsx"
---
# Feature UI Rules

- Keep components focused and understandable.
- Prefer explicit props and simple composition.
- Handle loading, error, empty, and success states explicitly.
- Avoid mixing heavy business logic directly into presentational components.
- Extract reusable UI primitives only when repetition is real.
- Prefer readable JSX over abstraction-heavy render helpers.
