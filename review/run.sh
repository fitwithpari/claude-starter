#!/bin/bash
# Usage: bash review/run.sh <path/to/file>
# Runs all active review agents sequentially.
# If any agent reports a FAIL, creates a GitHub issue labeled needs-triage.

set -e

TARGET="${1:?Usage: bash review/run.sh <path/to/file>}"

if [ ! -f "$TARGET" ]; then
  echo "Error: file not found: $TARGET"
  exit 1
fi

CONTENT=$(cat "$TARGET")
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
FAILURES=()

# Windows: resolve claude binary to unix-style path
CLAUDE_BIN="/c/Users/vijet/AppData/Roaming/npm/claude"
if ! command -v "$CLAUDE_BIN" &>/dev/null; then
  CLAUDE_BIN="claude"
fi

run_agent() {
  local label="$1"
  local prompt_file="$2"
  local prompt output
  prompt=$(cat "$prompt_file")

  echo ""
  echo "================================================================"
  echo "  REVIEWER: $label"
  echo "================================================================"

  output=$("$CLAUDE_BIN" --print "$prompt

## File to review: $TARGET

\`\`\`
$CONTENT
\`\`\`" 2>/dev/null)

  echo "$output"

  # Collect failures for auto-issue creation
  if echo "$output" | grep -qiE "^\s*(FAIL|✗ FAIL)"; then
    FAILURES+=("$label")
  fi
}

echo "Running review agents on: $TARGET"
echo "..."

# Uncomment agents as you add them to review/agents/.
# The more agents active, the tighter the feedback loop.

# run_agent "SEO / AI Discoverability" "$SCRIPT_DIR/agents/seo.md"
# run_agent "Mobile UX"                "$SCRIPT_DIR/agents/mobile.md"
# run_agent "Conversion Copy"          "$SCRIPT_DIR/agents/copy.md"
# run_agent "Security"                 "$SCRIPT_DIR/agents/security.md"

echo ""
echo "================================================================"
echo "  All reviews complete."
echo "================================================================"

# Feedback loop: if any agent failed, open a GitHub issue automatically
if [ ${#FAILURES[@]} -gt 0 ]; then
  echo ""
  echo "Review failures detected in: ${FAILURES[*]}"
  echo "Creating GitHub issue for triage..."

  BRANCH=$(git branch --show-current 2>/dev/null || echo "unknown")
  COMMIT=$(git rev-parse --short HEAD 2>/dev/null || echo "unknown")
  FAIL_LIST=$(printf -- "- %s\n" "${FAILURES[@]}")

  gh issue create \
    --title "Review failures in $TARGET ($COMMIT)" \
    --label "needs-triage" \
    --body "$(cat <<EOF
## Review failure report

**File:** \`$TARGET\`
**Branch:** \`$BRANCH\`
**Commit:** \`$COMMIT\`

## Failed reviewers

$FAIL_LIST

## Next steps

Run \`/triage\` to evaluate, then move to \`ready-for-agent\` if Ralph can fix it or \`ready-for-human\` if judgment is needed.
EOF
)"

  echo "Issue created and labeled needs-triage."
  exit 1
fi

exit 0
