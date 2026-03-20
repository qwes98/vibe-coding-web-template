---
paths:
  - "supabase/migrations/**/*.sql"
  - "supabase/seed.sql"
  - "supabase/config.toml"
---
# Supabase Schema and Migration Rules

- Keep schema changes explicit and reviewable.
- Prefer deterministic migrations.
- Do not create undocumented manual database drift.
- Design schema changes to work with RLS and client-side Supabase access patterns.
- Keep security assumptions aligned with frontend anon-client usage.
