---
name: smoke-test-update
description: >
  Update or add minimal smoke tests after a feature change.
  Follows the thin smoke test philosophy — no heavy unit tests.
disable-model-invocation: true
argument-hint: "[what changed]"
---

# Smoke Test Update

Read these first:
- [references/testing.md](references/testing.md)
- [references/features.md](references/features.md)

Task: $ARGUMENTS

Process:
1. Identify which critical flows were affected.
2. Check existing smoke tests in src/test/.
3. Update only what changed — do not add unnecessary tests.
4. Maintain minimum protections:
   - login form validation
   - protected route redirect
   - 1-2 core calculation tests
   - 1 important CRUD screen rendering test
5. Keep tests fast and deterministic.
