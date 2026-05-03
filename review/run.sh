#!/bin/bash
# Usage: bash review/run.sh <path/to/file>
# Runs review agents sequentially against a file.
# Add agents to this script as the project grows.

set -e

TARGET="${1:?Usage: bash review/run.sh <path/to/file>}"

if [ ! -f "$TARGET" ]; then
  echo "Error: file not found: $TARGET"
  exit 1
fi

CONTENT=$(cat "$TARGET")
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Windows: resolve claude binary to unix-style path
CLAUDE_BIN="/c/Users/vijet/AppData/Roaming/npm/claude"
if ! command -v "$CLAUDE_BIN" &>/dev/null; then
  CLAUDE_BIN="claude"
fi

run_agent() {
  local label="$1"
  local prompt_file="$2"
  local prompt
  prompt=$(cat "$prompt_file")
  echo ""
  echo "================================================================"
  echo "  REVIEWER: $label"
  echo "================================================================"
  "$CLAUDE_BIN" --print "$prompt

## File to review: $TARGET

\`\`\`
$CONTENT
\`\`\`" 2>/dev/null
}

echo "Running review agents on: $TARGET"
echo "..."

# Add agents below as you build them out.
# Uncomment when the agent file exists and is ready.

# run_agent "SEO / AI Discoverability" "$SCRIPT_DIR/agents/seo.md"
# run_agent "Mobile UX"                "$SCRIPT_DIR/agents/mobile.md"
# run_agent "Conversion Copy"          "$SCRIPT_DIR/agents/copy.md"
# run_agent "Security"                 "$SCRIPT_DIR/agents/security.md"

echo ""
echo "================================================================"
echo "  All reviews complete."
echo "================================================================"
