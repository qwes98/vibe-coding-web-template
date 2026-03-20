---
paths:
  - "supabase/functions/**/*.ts"
---
# Edge Function Rules

- Edge Functions are only for secrets, webhooks, and trusted third-party integrations.
- Do not move routine CRUD into Edge Functions if client + RLS is sufficient.
- Never expose secrets to the frontend.
- Keep functions narrow and purpose-specific.
- Avoid turning Edge Functions into a general backend layer.
- External API calls requiring secrets must go through Edge Functions.
