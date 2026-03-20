#!/usr/bin/env bash
# Verify that rule channel (.claude/rules/always) and skill reference channel
# do not have duplicated content.
set -euo pipefail

RULE_ALWAYS_DIR=".claude/rules/always"
SKILL_REF_GLOB=".claude/skills/*/references/*.md"

# Check if required directories exist
if [ ! -d "$RULE_ALWAYS_DIR" ]; then
  echo "Warning: $RULE_ALWAYS_DIR not found, skipping."
  exit 0
fi

tmp_rules="$(mktemp)"
tmp_refs="$(mktemp)"
trap 'rm -f "$tmp_rules" "$tmp_refs"' EXIT

# Collect signatures (headers and bullet points) from always rules
grep -hE '^(# |- )' "$RULE_ALWAYS_DIR"/*.md | sed 's/[[:space:]]\+/ /g' | sort -u > "$tmp_rules"

# Collect signatures from skill references
grep -hE '^(# |- )' $SKILL_REF_GLOB 2>/dev/null | sed 's/[[:space:]]\+/ /g' | sort -u > "$tmp_refs" || true

# Check for overlapping signatures
OVERLAPS=$(comm -12 "$tmp_rules" "$tmp_refs" || true)

if [ -n "$OVERLAPS" ]; then
  echo "❌ rule/skill reference channel duplication detected:"
  echo "$OVERLAPS"
  echo ""
  echo "Skill references must not duplicate content from .claude/rules/always/*."
  echo "Move work-guide content to skill references, keep invariant rules in always/*."
  exit 1
fi

echo "✅ Channel separation verified (no overlaps)."
