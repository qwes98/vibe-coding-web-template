---
name: supabase-change
description: >
  Modify Supabase integration: auth, CRUD, file storage, schema
  migrations, or Edge Functions. Enforces client+RLS first, Edge
  Functions only for secrets/webhooks.
disable-model-invocation: true
argument-hint: "[goal]"
---

# Supabase Change

Read these before planning:
- [references/supabase.md](references/supabase.md)
- [references/features.md](references/features.md) when feature services are involved
- [references/testing.md](references/testing.md) when critical flows change

Task: $ARGUMENTS

Process:
1. Read relevant files first.
2. Determine: is client + RLS sufficient, or are Edge Functions needed?
3. Never expose secrets to frontend code.
4. Keep schema changes as explicit migrations.
5. Keep Edge Functions narrow and purpose-specific.
6. Update smoke tests for auth/CRUD flow changes.

Boundary rules:
- Routine CRUD → client + RLS
- Secrets/webhooks/external API → Edge Functions only
- Service-role credentials → never in frontend
