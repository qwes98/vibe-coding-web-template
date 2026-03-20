# Smoke Test Checklist

When evaluating or updating smoke tests, follow this procedure:

## Minimum Protections

Ensure these always exist:
1. Login form validation test
2. Protected route redirect test
3. 1–2 core calculation function tests
4. 1 most important CRUD screen rendering test

## When to Update

- A critical flow (login, protected routes, core CRUD) was changed.
- A core calculation function was added or modified.
- An important screen's rendering was significantly altered.

## Principles

- Keep tests thin — meaningful behavior tests, not brittle implementation-detail tests.
- Keep tests fast and deterministic.
- Do not add unnecessary tests — update only what changed.
- Do not introduce large test frameworks.
