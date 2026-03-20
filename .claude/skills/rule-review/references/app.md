# App Change Checklist

When modifying routing or providers, follow this procedure:

## Pre-change

1. Read `src/app/router/` to understand current route structure.
2. Read `src/app/providers/` to understand current provider hierarchy.
3. Identify all files that will be affected.

## During change

- Keep route definitions centralized under `src/app/router/`.
- Ensure protected route logic remains explicit and testable.
- Use the simplest valid state mechanism (local → lifted → useReducer → Context + reducer).
- Split contexts by domain when needed — avoid a single global context.

## Post-change

- Verify no hidden redirect behavior was introduced.
- Confirm route components orchestrate pages without embedding infrastructure logic.
- Check that reducers remain pure.
