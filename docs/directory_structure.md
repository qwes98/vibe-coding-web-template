# Project Directory Structure

```text
your-project/
├── CLAUDE.md
├── .claude/
│   └── rules/
│       ├── always/
│       │   ├── architecture-core.md
│       │   ├── dependency-guard.md
│       │   └── workflow.md
│       ├── app/
│       │   ├── routing.md
│       │   └── providers.md
│       ├── features/
│       │   ├── forms-and-validation.md
│       │   ├── feature-ui.md
│       │   ├── feature-services.md
│       │   └── feature-domain.md
│       ├── supabase/
│       │   ├── supabase-client.md
│       │   ├── migrations-and-schema.md
│       │   └── edge-functions.md
│       ├── styling/
│       │   └── tailwind-and-ui.md
│       └── testing/
│           └── smoke-tests.md
├── supabase/
│   ├── config.toml
│   ├── migrations/
│   ├── functions/
│   │   └── <function-name>/
│   │       └── index.ts
│   └── seed.sql
├── public/
├── src/
│   ├── app/
│   │   ├── router/
│   │   │   ├── index.tsx
│   │   │   ├── routes.tsx
│   │   │   └── ProtectedRoute.tsx
│   │   └── providers/
│   │       ├── AppProviders.tsx
│   │       └── AuthProvider.tsx
│   ├── pages/
│   │   ├── auth/
│   │   │   ├── LoginPage.tsx
│   │   │   └── SignupPage.tsx
│   │   ├── dashboard/
│   │   │   └── DashboardPage.tsx
│   │   └── not-found/
│   │       └── NotFoundPage.tsx
│   ├── features/
│   │   ├── auth/
│   │   │   ├── components/
│   │   │   ├── hooks/
│   │   │   ├── schema/
│   │   │   ├── services/
│   │   │   ├── types/
│   │   │   └── utils/
│   │   └── <feature-name>/
│   │       ├── components/
│   │       ├── hooks/
│   │       ├── schema/
│   │       ├── services/
│   │       ├── types/
│   │       └── utils/
│   ├── components/
│   │   ├── ui/
│   │   ├── forms/
│   │   └── layout/
│   ├── contexts/
│   ├── reducers/
│   ├── hooks/
│   ├── lib/
│   │   ├── supabase/
│   │   │   ├── client.ts
│   │   │   ├── auth.ts
│   │   │   ├── storage.ts
│   │   │   └── types.ts
│   │   ├── constants/
│   │   └── utils/
│   ├── schemas/
│   ├── types/
│   ├── test/
│   │   ├── setup.ts
│   │   ├── auth/
│   │   │   ├── login-form.test.tsx
│   │   │   └── protected-route.test.tsx
│   │   ├── crud/
│   │   │   └── core-screen.test.tsx
│   │   └── domain/
│   │       └── core-calculation.test.ts
│   ├── App.tsx
│   ├── main.tsx
│   └── index.css
├── package.json
├── tsconfig.json
├── vite.config.ts
├── eslint.config.js
└── prettier.config.cjs
```

## Design Principles

- **Route-centric + Feature-centric hybrid structure**
- `src/pages` is thin: only screen composition, actual logic goes to `features/*` and `hooks`
- `src/lib/supabase` is shared infra only: common client, auth helper, storage helper, generated types
- `src/test` is for core protection only: smoke tests for critical flows
- Business units are grouped under `features/*` for safe AI-assisted modifications
- Supabase integration is restricted to `lib/supabase` and each feature's `services`
