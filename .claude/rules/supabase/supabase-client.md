---
paths:
  - "src/lib/supabase/**/*.ts"
  - "src/features/**/services/**/*.ts"
  - "src/app/providers/**/*.{ts,tsx}"
---
# Supabase Client Rules

- Use `@supabase/supabase-js` as the only frontend Supabase SDK.
- Centralize Supabase configuration under `src/lib/supabase/`.
- Do not use service role credentials in frontend code.
- Treat browser code as public.
- CRUD/Auth/File should use Supabase directly where appropriate.
- Respect RLS assumptions and do not design around bypassing them.
