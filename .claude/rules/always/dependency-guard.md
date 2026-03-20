# Dependency Guard Rules

## Approved frontend/runtime libraries
- react
- react-dom
- react-router
- @supabase/supabase-js
- react-hook-form
- zod
- @hookform/resolvers
- tailwindcss

## Approved tooling/testing libraries
- vite
- typescript
- eslint
- prettier
- vitest
- @testing-library/react
- @testing-library/user-event

## Forbidden additions
- Next.js
- SSR
- Server Components
- Zustand
- Redux
- TanStack Query
- SWR
- MobX
- Recoil
- Apollo Client
- CSS-in-JS
- UI component libraries
- custom backend servers
- Express
- Fastify
- NestJS
- Hono
- Koa
- Firebase
- Appwrite
- Hasura
- Prisma-based backend patterns

- If a task appears to require one of these, do not add it silently.
- Explain the conflict and propose a compliant alternative.
