# Supabase Change Checklist

When modifying Supabase integration, follow this procedure:

## Boundary Decision

Ask: **Is client + RLS sufficient, or are Edge Functions needed?**

| Scenario | Approach |
|----------|----------|
| Routine CRUD | Client + RLS |
| Auth flows | Client + RLS |
| File storage | Client + RLS |
| Secrets/API keys | Edge Functions only |
| Webhooks | Edge Functions only |
| External API requiring secrets | Edge Functions only |

## Client-side

- Use `@supabase/supabase-js` only.
- Centralize config under `src/lib/supabase/`.
- Never use service role credentials in frontend code.
- Respect RLS assumptions.

## Schema & Migrations

- Keep schema changes as explicit, reviewable migrations.
- Do not create undocumented manual database drift.
- Design changes to work with RLS and client-side access patterns.

## Edge Functions

- Keep functions narrow and purpose-specific.
- Do not move routine CRUD into Edge Functions.
- Never expose secrets to the frontend.
