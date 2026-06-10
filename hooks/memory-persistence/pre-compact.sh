#!/bin/bash
# Pre-Compact Hook - Save git state snapshot before context compaction
# Captures meaningful checkpoint data, not just timestamps

SESSIONS_DIR="$HOME/.claude/sessions"
TODAY=$(date +%Y-%m-%d)
SESSION_FILE="$SESSIONS_DIR/$TODAY-session.md"
NOW=$(date '+%H:%M:%S')

mkdir -p "$SESSIONS_DIR"

# Git context capture (same logic as session-end)
capture_git_context() {
    local output=""

    if ! git rev-parse --git-dir > /dev/null 2>&1; then
        echo "- Not a git repo"
        return
    fi

    local branch
    branch=$(git branch --show-current 2>/dev/null)
    output+="- Branch: \`$branch\`"$'\n'

    local commits
    commits=$(git log --oneline --since="midnight" 2>/dev/null | head -10)
    if [ -n "$commits" ]; then
        output+="- Commits today:"$'\n'
        while IFS= read -r line; do
            output+="  - $line"$'\n'
        done <<< "$commits"
    fi

    local modified
    modified=$(git diff --name-only 2>/dev/null | head -15)
    local staged
    staged=$(git diff --cached --name-only 2>/dev/null | head -15)

    if [ -n "$staged" ]; then
        output+="- Staged files:"$'\n'
        while IFS= read -r line; do
            output+="  - $line"$'\n'
        done <<< "$staged"
    fi

    if [ -n "$modified" ]; then
        output+="- Modified files:"$'\n'
        while IFS= read -r line; do
            output+="  - $line"$'\n'
        done <<< "$modified"
    fi

    local diffstat
    diffstat=$(git diff --stat 2>/dev/null | tail -1)
    if [ -n "$diffstat" ]; then
        output+="- Uncommitted changes: $diffstat"$'\n'
    fi

    echo "$output"
}

# Write compact checkpoint
cat >> "$SESSION_FILE" << EOF

### Compact checkpoint $NOW
$(capture_git_context)
---

EOF

echo "[PreCompact] Git state saved to $SESSION_FILE" >&2
