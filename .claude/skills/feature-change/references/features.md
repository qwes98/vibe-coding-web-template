# Feature Implementation Checklist

When implementing or refactoring features, follow this procedure:

## Structure

- Place feature-specific logic in the owning feature folder, not in global shared folders.
- Keep domain calculations and transformations as pure functions.
- Encapsulate feature-level orchestration in hooks and services.
- Keep raw Supabase access inside service modules or dedicated infrastructure wrappers.

## UI Components

- Handle loading, error, empty, and success states explicitly.
- Keep components focused — avoid mixing heavy business logic into presentational components.
- Extract reusable UI primitives only when repetition is real.

## Forms

- Use `react-hook-form` + `zod` + `@hookform/resolvers/zod` for all forms.
- Keep validation explicit and schema-driven.

## Services & Hooks

- Hooks may orchestrate UI state and service calls, but should not become mini-frameworks.
- Prefer direct, feature-scoped service functions over generic data abstractions.
