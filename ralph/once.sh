#!/bin/bash
# Run Ralph once, interactively (with permission prompts).
# Good for reviewing what Ralph intends to do before committing.
#
# Usage: bash ralph/once.sh

set -eo pipefail

# Sync ready-for-agent issues from GitHub first
bash "$(dirname "$0")/sync-issues.sh"

issues=$(cat issues/*.md 2>/dev/null || echo "No issues found")
commits=$(git log -n 5 --format="%H%n%ad%n%B---" --date=short 2>/dev/null || echo "No commits found")
prompt=$(cat ralph/prompt.md)

claude --permission-mode acceptEdits \
  "Previous commits: $commits Issues: $issues $prompt"
