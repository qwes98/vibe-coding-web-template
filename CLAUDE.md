# CLAUDE.md

## Project Overview

This project is a client-side React SPA built with:
- React 19
- Vite
- TypeScript
- React Router
- Tailwind CSS
- react-hook-form
- zod
- @hookform/resolvers
- @supabase/supabase-js
- Supabase
- Vitest
- Testing Library

## Non-Negotiable Constraints

- SSR is forbidden.
- Server Components are forbidden.
- Next.js features are forbidden.
- Do not add a separate backend server.
- Secrets must only be handled in Supabase Edge Functions or secure platform configuration.
- CRUD/Auth/File should use Supabase directly where appropriate.
- Secret handling, webhooks, and external integrations requiring secrets must go through Edge Functions.
- Do not add unapproved libraries.
- All source files must use TypeScript (`.ts`, `.tsx`). Plain JavaScript (`.js`, `.jsx`) is forbidden. Do not create, convert to, or accept `.js`/`.jsx` files in the source tree.

## Rule Files

Always follow:
- ./.claude/rules/always/architecture-core.md
- ./.claude/rules/always/dependency-guard.md
- ./.claude/rules/always/workflow.md
