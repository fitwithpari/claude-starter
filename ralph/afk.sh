#!/bin/bash
# Run Ralph in AFK mode for N iterations.
# Each iteration: picks one ready-for-agent issue, implements it via /tdd,
# runs feedback loops, commits, closes the issue.
#
# Usage: bash ralph/afk.sh <iterations>
# Example: bash ralph/afk.sh 5

set -eo pipefail

if [ -z "$1" ]; then
  echo "Usage: $0 <iterations>"
  exit 1
fi

# Sync ready-for-agent issues from GitHub before starting
bash "$(dirname "$0")/sync-issues.sh"

# jq filter to extract streaming text from assistant messages
stream_text='select(.type == "assistant").message.content[]? | select(.type == "text").text // empty | gsub("\n"; "\r\n") | . + "\r\n\n"'

# jq filter to extract final result
final_result='select(.type == "result").result // empty'

for ((i=1; i<=$1; i++)); do
  echo ""
  echo "================================================================"
  echo "  Ralph — iteration $i / $1"
  echo "================================================================"

  tmpfile=$(mktemp)
  trap "rm -f $tmpfile" EXIT

  commits=$(git log -n 5 --format="%H%n%ad%n%B---" --date=short 2>/dev/null || echo "No commits found")
  issues=$(cat issues/*.md 2>/dev/null || echo "No issues found")
  prompt=$(cat ralph/prompt.md)

  claude \
    --verbose \
    --print \
    --output-format stream-json \
    "Previous commits: $commits Issues: $issues $prompt" \
  | grep --line-buffered '^{' \
  | tee "$tmpfile" \
  | jq --unbuffered -rj "$stream_text"

  result=$(jq -r "$final_result" "$tmpfile")

  if [[ "$result" == *"<promise>NO MORE TASKS</promise>"* ]]; then
    echo ""
    echo "Ralph complete after $i iteration(s). No more AFK tasks."
    exit 0
  fi
done

echo ""
echo "Ralph reached max iterations ($1). Run again or check issues/."
