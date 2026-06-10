#!/bin/bash
# Session End Hook - Auto-capture git context on session stop
# Fixes: heredoc variable expansion, timestamp spam, missing git data

SESSIONS_DIR="$HOME/.claude/sessions"
TODAY=$(date +%Y-%m-%d)
SESSION_FILE="$SESSIONS_DIR/$TODAY-session.md"
NOW=$(date '+%Y-%m-%d %H:%M:%S')
HOUR=$(date '+%H:%M')

mkdir -p "$SESSIONS_DIR"

# --- Git context capture (reused by pre-compact) ---
capture_git_context() {
    local output=""

    if ! git rev-parse --git-dir > /dev/null 2>&1; then
        echo "- Not a git repo"
        return
    fi

    local branch
    branch=$(git branch --show-current 2>/dev/null)
    output+="- Branch: \`$branch\`"$'\n'

    # Today's commits
    local commits
    commits=$(git log --oneline --since="midnight" 2>/dev/null | head -10)
    if [ -n "$commits" ]; then
        output+="- Commits today:"$'\n'
        while IFS= read -r line; do
            output+="  - $line"$'\n'
        done <<< "$commits"
    else
        output+="- Commits today: none"$'\n'
    fi

    # Modified/untracked files
    local modified
    modified=$(git diff --name-only 2>/dev/null | head -15)
    local staged
    staged=$(git diff --cached --name-only 2>/dev/null | head -15)
    local untracked
    untracked=$(git ls-files --others --exclude-standard 2>/dev/null | head -10)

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

    if [ -n "$untracked" ]; then
        output+="- Untracked files:"$'\n'
        while IFS= read -r line; do
            output+="  - $line"$'\n'
        done <<< "$untracked"
    fi

    # Diff stat summary
    local diffstat
    diffstat=$(git diff --stat 2>/dev/null | tail -1)
    if [ -n "$diffstat" ]; then
        output+="- Uncommitted changes: $diffstat"$'\n'
    fi

    echo "$output"
}

# --- Create session file with header if new ---
if [ ! -f "$SESSION_FILE" ]; then
    cat > "$SESSION_FILE" << EOF
# Session: $TODAY

## Auto-Captured Context
$(capture_git_context)

## Working Directory
- $(pwd)

---

EOF
    echo "[SessionEnd] Created session: $SESSION_FILE"
else
    # Update git snapshot (replace the Auto-Captured Context section)
    # Append a new snapshot block instead of spamming timestamps
    local_context=$(capture_git_context)

    # Deduplicate: only append if last entry was >5 min ago
    last_entry=$(grep -o 'Git snapshot [0-9:]*' "$SESSION_FILE" | tail -1 | grep -o '[0-9:]*$')
    if [ -n "$last_entry" ]; then
        last_min=${last_entry:0:2}${last_entry:3:2}
        now_min=$(date '+%H%M')
        diff=$((10#$now_min - 10#$last_min))
        if [ "$diff" -lt 5 ] && [ "$diff" -ge 0 ]; then
            echo "[SessionEnd] Skipped (last snapshot <5 min ago)"
            exit 0
        fi
    fi

    cat >> "$SESSION_FILE" << EOF
### Git snapshot $HOUR
$local_context
---

EOF
    echo "[SessionEnd] Updated session: $SESSION_FILE"
fi
