---
paths:
  - "src/features/**/services/**/*.ts"
  - "src/features/**/hooks/**/*.{ts,tsx}"
  - "src/hooks/**/*.{ts,tsx}"
---
# Feature Service and Hook Rules

- Encapsulate feature-level orchestration in hooks and services.
- Keep raw Supabase access inside service modules or dedicated infrastructure wrappers.
- Hooks may orchestrate UI state and service calls, but should not become mini-frameworks.
- Avoid scattering query and mutation logic across pages and leaf components.
- Prefer direct, feature-scoped service functions over generic data abstractions.
