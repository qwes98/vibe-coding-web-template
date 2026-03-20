---
paths:
  - "src/test/**/*.{ts,tsx}"
  - "**/*.test.{ts,tsx}"
  - "vitest.config.{ts,js,mjs}"
---
# Smoke Test Rules

- This project uses thin smoke tests, not a large unit-test-heavy approach.
- Maintain these minimum protections:
  - login form validation test
  - protected route redirect test
  - 1 to 2 core calculation function tests
  - 1 most important CRUD screen rendering test
- Prefer meaningful behavior tests over brittle implementation-detail tests.
- Keep tests fast and deterministic.
- Do not introduce large test frameworks unless explicitly requested.
