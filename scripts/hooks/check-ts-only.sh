#!/usr/bin/env bash
# Block creation of .js/.jsx source files (TypeScript only policy)
# Called by Claude Code PreToolUse hook for Write tool
set -euo pipefail

TOOL_INPUT="${CLAUDE_TOOL_INPUT:-}"

# Extract file path from tool input
FILE_PATH=$(echo "$TOOL_INPUT" | grep -oE '"file_path"\s*:\s*"[^"]*"' | sed 's/"file_path"\s*:\s*"//' | tr -d '"' || true)

if [ -z "$FILE_PATH" ]; then
  exit 0
fi

# Only block .js/.jsx files under src/
if echo "$FILE_PATH" | grep -qE 'src/.*\.(js|jsx)$'; then
  echo "BLOCKED: Cannot create .js/.jsx files under src/."
  echo "This project enforces TypeScript only (.ts/.tsx)."
  echo "File: $FILE_PATH"
  exit 2
fi

exit 0
