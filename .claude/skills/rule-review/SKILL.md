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
- Compliant items (brief)
- Warnings (ambiguous but not blocking)
- Violations (must fix)
- Suggestions (missing tests, cleanup opportunities)
