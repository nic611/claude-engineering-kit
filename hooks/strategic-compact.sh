#!/bin/bash
# Strategic Compact Suggester
# 在 PreToolUse 时建议手动 compaction
# 来源: Longform Guide to Everything Claude Code
#
# 为什么手动优于自动:
# - Auto-compact 在任意时间点发生，通常在任务中途
# - Strategic compacting 在逻辑阶段之间保留 context
# - 在探索后、执行前 compact
# - 在完成里程碑后、开始下一个前 compact

COUNTER_FILE="/tmp/claude-tool-count-$$"
THRESHOLD=${COMPACT_THRESHOLD:-50}

# 初始化或增加计数器
if [ -f "$COUNTER_FILE" ]; then
    count=$(cat "$COUNTER_FILE")
    count=$((count + 1))
    echo "$count" > "$COUNTER_FILE"
else
    echo "1" > "$COUNTER_FILE"
    count=1
fi

# 达到阈值时建议 compact
if [ "$count" -eq "$THRESHOLD" ]; then
    echo "[StrategicCompact] $THRESHOLD tool calls reached - consider /compact if transitioning phases" >&2
fi

# 每 100 次再次提醒
if [ $((count % 100)) -eq 0 ] && [ "$count" -gt "$THRESHOLD" ]; then
    echo "[StrategicCompact] $count tool calls - heavy session, consider /compact" >&2
fi
