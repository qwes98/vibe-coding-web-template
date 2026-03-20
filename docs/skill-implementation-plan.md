# Skill & Hook 구현 계획서

> 작성일: 2026-03-20
> 기반 문서: `docs/making-skill-context.md`

---

## 1. 설계 원칙

### 핵심 판단 기준

| 구분 | 메커니즘 | 용도 |
|------|----------|------|
| **Rule 채널(전역)** | `.claude/rules/always/*` | 모든 대화에서 자동 적용되는 불변 규칙 |
| **Skill 채널(작업별)** | `.claude/skills/*/references/*.md` | 특정 워크플로우에서만 읽는 task-specific 지침 |
| **강제 차단** | `hooks` (settings.json) | 규칙 위반을 deterministic하게 차단 |

### 설계 방향

1. **Skill = 워크플로우 단위**, Rule = 전역 불변 제약 단위
2. **단일 채널 원칙**: 각 규칙 문서는 `rule` 또는 `skill reference` 중 한 채널에서만 관리 (중복 배치 금지)
3. **Progressive disclosure**: SKILL.md는 짧게, 필요한 reference만 on-demand로 읽기
4. **Skill 내 파일 참조**: skill root 기준 상대경로, one level deep (`references/*.md`)
5. **always 규칙 분리**: `.claude/rules/always/*`는 skill reference pack으로 복제하지 않음

---

## 2. 최종 디렉토리 구조

```
.claude/
├── rules/                          # (기존 — canonical source, 변경 없음)
│   ├── always/
│   │   ├── architecture-core.md
│   │   ├── dependency-guard.md
│   │   └── workflow.md
│   ├── app/
│   │   ├── providers.md
│   │   └── routing.md
│   ├── features/
│   │   ├── feature-domain.md
│   │   ├── feature-services.md
│   │   ├── feature-ui.md
│   │   └── forms-and-validation.md
│   ├── styling/
│   │   └── tailwind-and-ui.md
│   ├── supabase/
│   │   ├── supabase-client.md
│   │   ├── migrations-and-schema.md
│   │   └── edge-functions.md
│   └── testing/
│       └── smoke-tests.md
│
├── skills/                         # (신규)
│   ├── plan-change/
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── app.md
│   │       ├── features.md
│   │       ├── supabase.md
│   │       └── testing.md
│   │
│   ├── feature-change/
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── app.md
│   │       ├── features.md
│   │       ├── styling.md
│   │       └── testing.md
│   │
│   ├── supabase-change/
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── features.md
│   │       ├── supabase.md
│   │       └── testing.md
│   │
│   ├── rule-review/
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── app.md
│   │       ├── features.md
│   │       ├── styling.md
│   │       ├── supabase.md
│   │       └── testing.md
│   │
│   ├── smoke-test-update/
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── features.md
│   │       └── testing.md
│   │
│   └── ui-polish/
│       ├── SKILL.md
│       └── references/
│           ├── features.md
│           └── styling.md
│
├── settings.json                   # (신규 — hooks 정의)
└── settings.local.json             # (선택 — 로컬 환경별 설정)

scripts/
└── verify-channel-separation.sh    # (신규 — rule/skill reference 중복 검증)
```

---

## 3. Reference Pack 정의

단일 채널 원칙에 따라, `always` 규칙은 rule 채널에만 두고 skill reference로 복제하지 않는다.

| Pack 파일명 | 채널 | 내용 기준 |
|-------------|------|-----------|
| `app.md` | skill reference 전용 | 라우팅/프로바이더 변경 시 작업 절차와 체크리스트 |
| `features.md` | skill reference 전용 | feature 구현/리팩터링 절차, 로직 분리 기준 |
| `styling.md` | skill reference 전용 | Tailwind 기반 UI 상태 점검/정리 기준 |
| `supabase.md` | skill reference 전용 | client+RLS/Edge Function 경계 판단 절차 |
| `testing.md` | skill reference 전용 | thin smoke test 갱신 기준 |

### 채널 분리 규칙

1. `.claude/rules/always/*`는 **rule 전용**으로 유지한다.
2. skill `references/*.md`는 **작업 가이드/체크리스트 전용**으로 작성한다.
3. rule 파일 원문을 pack으로 복사하지 않는다.
4. 동일한 규칙 문장/블록을 rule과 skill reference 양쪽에 중복 배치하지 않는다.

### 검증 방식

`scripts/verify-channel-separation.sh`로 아래를 검사한다.

- `always/*` 문구가 `skills/*/references/*.md`에 복제되었는지 검사
- rule 원문 대량 복사(헤더/불릿 시그니처) 패턴 검사
- 위반 시 실패(exit 1)로 CI/로컬에서 즉시 감지

---

## 4. Skill 상세 설계

### 4-1. plan-change (변경 계획 수립)

| 항목 | 값 |
|------|-----|
| **역할** | 코딩 전 영향 파일 탐색 → 규칙 충돌 체크 → 최소 변경 계획 제안 |
| **context** | `fork` (독립 컨텍스트에서 실행) |
| **agent** | `Plan` |
| **쓰기 여부** | 읽기 전용 |
| **참조 pack** | app, features, supabase, testing |
| **호출 예시** | `/plan-change 로그인 페이지에 소셜 로그인 버튼 추가` |

**SKILL.md 골격:**
```markdown
---
name: plan-change
description: >
  Analyze impact and propose a minimal, rule-compliant change plan
  before writing any code. Use for non-trivial changes.
context: fork
agent: Plan
argument-hint: "[task description]"
---

# Plan Change

Read these references first:
- [references/features.md](references/features.md)
- [references/app.md](references/app.md)
- [references/supabase.md](references/supabase.md)
- [references/testing.md](references/testing.md)

Task: $ARGUMENTS

Process:
1. Identify all files affected by this change.
2. Read each affected file.
3. Check for rule violations or conflicts.
4. Propose the smallest compliant change plan.
5. List any smoke tests that need updating.
6. Flag risks or ambiguities.

Output: A numbered step-by-step plan, not code.
```

---

### 4-2. feature-change (기능 구현/수정)

| 항목 | 값 |
|------|-----|
| **역할** | pages, features, components, hooks, services, utils, types 변경 |
| **context** | `inline` (현재 대화에서 직접 실행) |
| **쓰기 여부** | 쓰기 가능 (`disable-model-invocation: true`) |
| **참조 pack** | app, features, styling, testing |
| **호출 예시** | `/feature-change 대시보드에 최근 활동 위젯 추가` |

**SKILL.md 골격:**
```markdown
---
name: feature-change
description: >
  Implement or refactor a feature in this React/Vite/TypeScript SPA.
  Use when changing pages, feature folders, hooks, services, forms,
  or components.
disable-model-invocation: true
argument-hint: "[goal]"
---

# Feature Change

Read these before planning:
- [references/features.md](references/features.md)
- [references/app.md](references/app.md) when routing/providers/pages are touched
- [references/styling.md](references/styling.md) for TSX/UI edits
- [references/testing.md](references/testing.md) when a critical flow changes

Task: $ARGUMENTS

Process:
1. Read relevant files first.
2. Propose the smallest compliant change.
3. Keep business logic in hooks/services/pure utils, not large UI components.
4. Use only approved dependencies.
5. Update thin smoke tests when important flows changed.
```

---

### 4-3. supabase-change (Supabase 관련 변경)

| 항목 | 값 |
|------|-----|
| **역할** | auth, CRUD, file/storage, schema migration, Edge Function 변경 |
| **context** | `inline` |
| **쓰기 여부** | 쓰기 가능 (`disable-model-invocation: true`) |
| **참조 pack** | features, supabase, testing |
| **호출 예시** | `/supabase-change 프로필 이미지 업로드 기능 추가` |

**SKILL.md 골격:**
```markdown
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
```

---

### 4-4. rule-review (규칙 준수 감사)

| 항목 | 값 |
|------|-----|
| **역할** | 현재 diff 또는 대상 파일의 규칙 위반 / 리스크 / 누락 테스트 점검 |
| **context** | `fork` |
| **agent** | `Explore` (읽기 전용 탐색) |
| **쓰기 여부** | 읽기 전용 |
| **참조 pack** | app, features, styling, supabase, testing (전부) |
| **호출 예시** | `/rule-review` (현재 변경사항 기준) |

**SKILL.md 골격:**
```markdown
---
name: rule-review
description: >
  Audit current changes or target files against all project rules.
  Reports violations, ambiguities, risks, and missing smoke tests.
  Read-only — does not modify files.
context: fork
agent: Explore
argument-hint: "[optional: specific files or scope]"
---

# Rule Review

Read ALL references:
- [references/app.md](references/app.md)
- [references/features.md](references/features.md)
- [references/styling.md](references/styling.md)
- [references/supabase.md](references/supabase.md)
- [references/testing.md](references/testing.md)

Task: Review $ARGUMENTS (or current git diff if no argument given)

Check for:
1. Architecture rule violations
2. Forbidden dependency additions
3. Workflow rule violations (unread files, unrelated refactors)
4. Supabase boundary violations
5. Missing or broken smoke tests
6. Styling rule violations

Output format:
- ✅ Compliant items (brief)
- ⚠️ Warnings (ambiguous but not blocking)
- ❌ Violations (must fix)
- 📝 Suggestions (missing tests, cleanup opportunities)
```

---

### 4-5. smoke-test-update (스모크 테스트 갱신)

| 항목 | 값 |
|------|-----|
| **역할** | 변경에 필요한 최소한의 smoke test만 갱신/추가 |
| **context** | `inline` |
| **쓰기 여부** | 쓰기 가능 (`disable-model-invocation: true`) |
| **참조 pack** | features, testing |
| **호출 예시** | `/smoke-test-update 로그인 폼 변경에 맞춰 테스트 갱신` |

**SKILL.md 골격:**
```markdown
---
name: smoke-test-update
description: >
  Update or add minimal smoke tests after a feature change.
  Follows the thin smoke test philosophy — no heavy unit tests.
disable-model-invocation: true
argument-hint: "[what changed]"
---

# Smoke Test Update

Read these first:
- [references/testing.md](references/testing.md)
- [references/features.md](references/features.md)

Task: $ARGUMENTS

Process:
1. Identify which critical flows were affected.
2. Check existing smoke tests in src/test/.
3. Update only what changed — do not add unnecessary tests.
4. Maintain minimum protections:
   - login form validation
   - protected route redirect
   - 1-2 core calculation tests
   - 1 important CRUD screen rendering test
5. Keep tests fast and deterministic.
```

---

### 4-6. ui-polish (UI 다듬기)

| 항목 | 값 |
|------|-----|
| **역할** | 기능 완성 후 Tailwind 범위 내 UI 상태 명확화, 반복 패턴 정리 |
| **context** | `inline` |
| **쓰기 여부** | 쓰기 가능 (`disable-model-invocation: true`) |
| **참조 pack** | features, styling |
| **호출 예시** | `/ui-polish 대시보드 페이지 loading/error/empty 상태 개선` |

**SKILL.md 골격:**
```markdown
---
name: ui-polish
description: >
  Polish UI within Tailwind-only constraints after features are
  stable. Clarify loading/error/empty/success states, extract
  reusable primitives only when repetition is real.
disable-model-invocation: true
argument-hint: "[target page or component]"
---

# UI Polish

Read these first:
- [references/styling.md](references/styling.md)
- [references/features.md](references/features.md)

Task: $ARGUMENTS

Process:
1. Read the target component/page files.
2. Check all UI states: loading, error, empty, success.
3. Apply Tailwind-only styling improvements.
4. Extract reusable primitives ONLY when repetition is real.
5. Do not add new dependencies or CSS-in-JS.
6. Keep changes minimal and focused on the target.
```

---

## 5. Hook 설계

Hook은 skill/rule이 advisory인 것과 달리 **deterministic하게 차단**하는 역할이다.
반드시 지켜야 하는 제약만 hook으로 건다.

### 5-1. dependency-guard hook

**목적**: `package.json` 변경 시 미승인 dependency 추가를 차단

```jsonc
// .claude/settings.json (hooks 부분)
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [
          {
            "type": "command",
            "command": "bash scripts/hooks/check-dependency-guard.sh \"$FILE_PATH\"",
            "description": "Block unapproved dependency additions to package.json"
          }
        ]
      }
    ]
  }
}
```

**스크립트 로직** (`scripts/hooks/check-dependency-guard.sh`):
- 대상 파일이 `package.json`이 아니면 즉시 통과
- 대상 파일이 `package.json`이면 diff를 파싱하여 새로 추가된 dependency가 approved list에 있는지 확인
- 미승인 dependency 발견 시 비정상 종료 + 메시지 출력

### 5-2. js-file-guard hook

**목적**: `.js`/`.jsx` 소스 파일 생성 차단 (TypeScript only 정책)

```jsonc
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Write",
        "hooks": [
          {
            "type": "command",
            "command": "bash scripts/hooks/check-ts-only.sh \"$FILE_PATH\"",
            "description": "Block creation of .js/.jsx source files"
          }
        ]
      }
    ]
  }
}
```

**스크립트 로직** (`scripts/hooks/check-ts-only.sh`):
- 파일 경로가 `src/**/*.js` 또는 `src/**/*.jsx` 패턴이면 차단
- 설정 파일(vite.config.ts 등)은 허용

### 5-3. migration-safety hook (선택)

**목적**: `supabase/migrations/` 기존 파일 직접 수정 차단 (새 migration만 허용)

```jsonc
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Edit",
        "hooks": [
          {
            "type": "command",
            "command": "bash scripts/hooks/check-migration-immutable.sh \"$FILE_PATH\"",
            "description": "Prevent editing existing migration files"
          }
        ]
      }
    ]
  }
}
```

---

## 6. 외부/공식 Skill 활용 계획

| Skill | 용도 | 시기 |
|-------|------|------|
| **skill-creator** | 새 skill 생성, 기존 skill 수정/개선, 평가 | 1단계부터 즉시 |
| **webapp-testing** | Playwright 기반 로컬 SPA 검증 (dev workflow용) | 2단계 |
| **frontend-design** | Tailwind 범위 내 UI polish (기능 안정화 후) | 3단계 |
| **/simplify** (내장) | 변경 파일 중복/품질/효율성 점검 | 상시 |
| **/batch** (내장) | 대규모 병렬 변경 (src/ 충분히 채워진 후) | 3단계 |

**보류**: `web-artifacts-builder` — shadcn/ui, Parcel 전제이므로 이 프로젝트의 UI component library 금지 정책과 충돌

---

## 7. 작업 순서

### 1단계: 기반 인프라 (지금 즉시)

```
순서  작업                                      산출물
─────────────────────────────────────────────────────────────
1-1   채널 분리 정책 문서화                       docs/skill-implementation-plan.md
1-2   Reference pack 5개 작성                     각 skill의 references/*.md
1-3   plan-change skill 작성                     .claude/skills/plan-change/
1-4   feature-change skill 작성                  .claude/skills/feature-change/
1-5   supabase-change skill 작성                 .claude/skills/supabase-change/
1-6   rule-review skill 작성                     .claude/skills/rule-review/
1-7   dependency-guard hook 작성                 scripts/hooks/ + settings.json
1-8   js-file-guard hook 작성                    scripts/hooks/ + settings.json
1-9   검증: 각 skill 호출 테스트 + hook 차단 확인
```

**1단계 완료 기준**:
- 4개 core skill이 모두 `/plan-change`, `/feature-change`, `/supabase-change`, `/rule-review`로 호출 가능
- Hook이 미승인 dependency 추가와 .js 파일 생성을 실제로 차단
- always 규칙과 skill reference 간 중복이 없음

### 2단계: 보조 Skill 추가

```
순서  작업                                      산출물
─────────────────────────────────────────────────────────────
2-1   smoke-test-update skill 작성               .claude/skills/smoke-test-update/
2-2   webapp-testing (공식) 설치/설정
2-3   migration-safety hook 작성 (선택)          scripts/hooks/
2-4   검증: smoke-test-update 실사용 테스트
```

**2단계 완료 기준**:
- `/smoke-test-update`로 변경 후 테스트 갱신 워크플로우 동작
- Migration 파일 보호 hook 동작 (선택)

### 3단계: Polish & Scale

```
순서  작업                                      산출물
─────────────────────────────────────────────────────────────
3-1   ui-polish skill 작성                       .claude/skills/ui-polish/
3-2   frontend-design (공식) 연동 검토
3-3   /simplify, /batch 실사용 시작
3-4   전체 skill/hook 회고 및 조정
```

**3단계 완료 기준**:
- 6개 로컬 skill + 2~3개 공식 skill이 안정적으로 운영
- Hook이 주요 제약을 deterministic하게 보호

---

## 8. 채널 분리 검증 스크립트 설계

```bash
#!/usr/bin/env bash
# scripts/verify-channel-separation.sh
# rule 채널(.claude/rules/always)과 skill reference 채널 간 중복 검사

set -euo pipefail

RULE_ALWAYS_DIR=".claude/rules/always"
SKILL_REF_GLOB=".claude/skills/*/references/*.md"

tmp_rules="$(mktemp)"
tmp_refs="$(mktemp)"

# always 규칙의 시그니처(헤더/핵심 불릿) 수집
grep -hE '^(# |- )' "$RULE_ALWAYS_DIR"/*.md | sed 's/[[:space:]]\+/ /g' | sort -u > "$tmp_rules"

# skill references의 시그니처 수집
grep -hE '^(# |- )' $SKILL_REF_GLOB 2>/dev/null | sed 's/[[:space:]]\+/ /g' | sort -u > "$tmp_refs" || true

# 교집합이 있으면 중복으로 간주
if comm -12 "$tmp_rules" "$tmp_refs" | grep -q '.'; then
  echo "❌ rule/skill reference 채널 중복 감지"
  comm -12 "$tmp_rules" "$tmp_refs"
  exit 1
fi

echo "✅ channel separation verified (no overlaps)."
```

---

## 9. Skill × Reference Pack 매트릭스

어떤 skill이 어떤 reference pack을 읽는지 한눈에 보기:

| Skill | app | features | styling | supabase | testing |
|-------|:---:|:--------:|:-------:|:--------:|:-------:|
| plan-change | ● | ● | | ● | ● |
| feature-change | ● | ● | ● | | ● |
| supabase-change | | ● | | ● | ● |
| rule-review | ● | ● | ● | ● | ● |
| smoke-test-update | | ● | | | ● |
| ui-polish | | ● | ● | | |

---

## 10. 주의사항 및 결정 로그

### 보류한 것들

1. **web-artifacts-builder**: shadcn/ui + Parcel 전제 → UI component library 금지 정책과 충돌
2. **feature-change에서 supabase pack 제외**: supabase 관련 변경은 `/supabase-change`로 분리. 단, feature-change SKILL.md에서 "supabase 관련이면 supabase pack도 읽으라"는 조건부 안내는 포함 가능

### 확정한 결정

1. **단일 채널 원칙 채택**: 각 규칙 문서는 `rule` 또는 `skill reference` 중 한 채널에서만 관리
2. **always 규칙은 rule 전용**: `.claude/rules/always/*`를 어떤 skill pack에도 복제하지 않음
3. **sync(복사) 폐기, verify(검증) 채택**: rule 원문 복사 대신 채널 중복을 자동 검증

### 열린 결정

1. **Hook의 `$FILE_PATH` 변수**: Claude Code hook spec에서 실제 제공하는 환경변수명 확인 필요. 구현 시점에 공식 문서 재확인
2. **settings.json 위치**: 프로젝트 로컬(`.claude/settings.json`) vs 글로벌(`~/.claude/settings.json`). Hook은 프로젝트 단위이므로 `.claude/settings.json` 권장
3. **검증 스크립트 자동화**: git hook (pre-commit)으로 자동 실행할지, 수동 실행으로 둘지는 팀 선호에 따라 결정
