#!/bin/bash
# Session Start Hook - Show auto-captured context from recent sessions
# Displays git state and changes since last session

SESSIONS_DIR="$HOME/.claude/sessions"
TODAY=$(date +%Y-%m-%d)

# Find most recent session file (prefer .md, fallback to .tmp)
latest_session=$(find "$SESSIONS_DIR" -name "*.md" -mtime -7 2>/dev/null | sort -r | head -1)
if [ -z "$latest_session" ]; then
    latest_session=$(find "$SESSIONS_DIR" -name "*.tmp" -mtime -7 2>/dev/null | sort -r | head -1)
fi

# List recent sessions
recent_sessions=$(find "$SESSIONS_DIR" -name "*.md" -o -name "*.tmp" 2>/dev/null | sort -r | head -5)

if [ -n "$recent_sessions" ]; then
    echo ""
    echo "[SessionStart] Found recent sessions:"
    for session in $recent_sessions; do
        basename "$session"
    done
fi

# Show auto-captured context from last session
if [ -n "$latest_session" ]; then
    echo ""
    echo "[SessionStart] Last session context:"

    # Extract the Auto-Captured Context section
    context=$(sed -n '/## Auto-Captured Context/,/^---$/p' "$latest_session" 2>/dev/null | head -20)
    if [ -n "$context" ]; then
        echo "$context"
    fi

    # Show the last git snapshot if different from header
    last_snapshot=$(grep -A 20 '### Git snapshot' "$latest_session" 2>/dev/null | tail -20)
    if [ -n "$last_snapshot" ]; then
        echo ""
        echo "[SessionStart] Last git snapshot:"
        echo "$last_snapshot" | head -15
    fi
fi

# Show what changed since last session (if in a git repo)
if git rev-parse --git-dir > /dev/null 2>&1; then
    echo ""
    echo "[SessionStart] Current git state:"
    branch=$(git branch --show-current 2>/dev/null)
    echo "  Branch: $branch"

    # Commits since last session file modification
    if [ -n "$latest_session" ]; then
        session_date=$(stat -f '%Sm' -t '%Y-%m-%d %H:%M:%S' "$latest_session" 2>/dev/null)
        if [ -n "$session_date" ]; then
            new_commits=$(git log --oneline --since="$session_date" 2>/dev/null | head -5)
            if [ -n "$new_commits" ]; then
                echo "  New commits since last session:"
                while IFS= read -r line; do
                    echo "    $line"
                done <<< "$new_commits"
            fi
        fi
    fi

    # Current uncommitted changes
    diffstat=$(git diff --stat 2>/dev/null | tail -1)
    if [ -n "$diffstat" ]; then
        echo "  Uncommitted: $diffstat"
    fi
fi

echo ""
echo "Use: cat <session-file> to load context"
echo ""
