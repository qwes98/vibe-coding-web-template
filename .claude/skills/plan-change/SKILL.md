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
