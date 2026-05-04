#!/bin/bash
# Pulls ready-for-agent issues from GitHub into issues/ as local markdown.
# Run this before ralph/afk.sh or ralph/once.sh.
#
# Usage: bash ralph/sync-issues.sh

set -eo pipefail

ISSUES_DIR="$(cd "$(dirname "$0")/../issues" && pwd)"
DONE_DIR="$ISSUES_DIR/done"

mkdir -p "$ISSUES_DIR" "$DONE_DIR"

echo "Fetching ready-for-agent issues from GitHub..."

# Collect numbers already moved to done/ so we don't re-fetch them
done_numbers=()
for f in "$DONE_DIR"/*.md; do
  [ -f "$f" ] || continue
  num=$(basename "$f" | grep -oE '^[0-9]+')
  [ -n "$num" ] && done_numbers+=("$num")
done

# Fetch all ready-for-agent issues
issues_json=$(gh issue list \
  --label "ready-for-agent" \
  --state open \
  --json number,title,body,labels \
  --jq '[.[] | {number, title, body, labels: [.labels[].name]}]')

count=0
while IFS= read -r issue; do
  number=$(echo "$issue" | jq -r '.number')
  title=$(echo "$issue" | jq -r '.title')
  body=$(echo "$issue" | jq -r '.body')

  # Skip if already in done/
  skip=false
  for n in "${done_numbers[@]}"; do
    [ "$n" = "$number" ] && skip=true && break
  done
  $skip && continue

  # Slugify title for filename
  slug=$(echo "$title" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | sed 's/--*/-/g' | sed 's/^-\|-$//g' | cut -c1-40)
  outfile="$ISSUES_DIR/${number}-${slug}.md"

  # Don't overwrite if already synced (could have local notes appended)
  if [ -f "$outfile" ]; then
    echo "  skip #${number} — already exists locally"
    continue
  fi

  cat > "$outfile" <<EOF
# Issue #${number}: ${title}

**GitHub:** $(gh repo view --json url -q .url)/issues/${number}
**Labels:** ready-for-agent
**Type:** AFK

${body}
EOF

  echo "  synced #${number}: ${title}"
  count=$((count + 1))
done < <(echo "$issues_json" | jq -c '.[]')

echo "Done — $count issue(s) synced to issues/"
