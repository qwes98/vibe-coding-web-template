# Styling Checklist

When modifying UI styling, follow this procedure:

## Principles

- Use Tailwind CSS utility classes only — no CSS-in-JS, no custom styling systems.
- Keep utility usage readable and consistent.
- Favor consistency over novelty.

## UI State Clarity

For every component, verify these states are handled:
- **Loading**: skeleton or spinner shown
- **Error**: clear error message displayed
- **Empty**: meaningful empty state, not blank screen
- **Success**: expected content rendered

## Extraction Rules

- Extract repeated UI patterns into reusable components only when repetition is real (3+ instances).
- Do not create premature abstractions for one-time patterns.
- Prefer readable JSX over abstraction-heavy render helpers.
