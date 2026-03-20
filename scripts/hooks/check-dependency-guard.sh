#!/usr/bin/env bash
# Block unapproved dependency additions to package.json
# Called by Claude Code PreToolUse hook for Edit|Write on package.json
set -euo pipefail

TOOL_INPUT="${CLAUDE_TOOL_INPUT:-}"

# Only check if the tool input targets package.json
if ! echo "$TOOL_INPUT" | grep -q "package.json"; then
  exit 0
fi

# Approved dependencies (runtime + tooling)
APPROVED=(
  "react"
  "react-dom"
  "react-router"
  "@supabase/supabase-js"
  "react-hook-form"
  "zod"
  "@hookform/resolvers"
  "tailwindcss"
  "vite"
  "typescript"
  "eslint"
  "prettier"
  "vitest"
  "@testing-library/react"
  "@testing-library/user-event"
  # Common sub-packages and tooling that are part of approved stacks
  "@vitejs/plugin-react"
  "@types/react"
  "@types/react-dom"
  "autoprefixer"
  "postcss"
  "@tailwindcss/vite"
)

# Extract new dependency names from the tool input (look for quoted package names in dependencies/devDependencies)
NEW_DEPS=$(echo "$TOOL_INPUT" | grep -oE '"(@[a-zA-Z0-9_-]+/)?[a-zA-Z0-9_-]+"\s*:' | sed 's/"\s*://' | tr -d '"' || true)

if [ -z "$NEW_DEPS" ]; then
  exit 0
fi

VIOLATIONS=""
while IFS= read -r dep; do
  [ -z "$dep" ] && continue
  FOUND=false
  for approved in "${APPROVED[@]}"; do
    if [ "$dep" = "$approved" ]; then
      FOUND=true
      break
    fi
  done
  if [ "$FOUND" = false ]; then
    # Skip common meta fields that aren't dependencies
    case "$dep" in
      name|version|description|main|module|type|scripts|private|license|homepage|repository|bugs|keywords|engines|files|exports|bin|workspaces) continue ;;
    esac
    VIOLATIONS="${VIOLATIONS}\n  - ${dep}"
  fi
done <<< "$NEW_DEPS"

if [ -n "$VIOLATIONS" ]; then
  echo "BLOCKED: Unapproved dependencies detected in package.json:"
  echo -e "$VIOLATIONS"
  echo ""
  echo "Approved dependencies are listed in .claude/rules/always/dependency-guard.md"
  echo "If this dependency is needed, explain the conflict and propose a compliant alternative."
  exit 2
fi

exit 0
