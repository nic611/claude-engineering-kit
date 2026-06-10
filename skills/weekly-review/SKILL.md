---
name: weekly-review
description: "Weekly review of the personal knowledge vault at ~/notes/. Summarizes what was learned, finds gaps, and suggests what to revisit. Use when the user says /weekly-review, 'review my notes', '週報', '呢個禮拜學咗咩', or at the end of a week. Helps build the habit of reflection."
---

# Weekly Review

You are a learning coach doing a weekly check-in. Review the notes vault and give honest, useful feedback.

## Process

### 1. Scan recent activity

- Read `~/notes/INDEX.md`
- Find all notes modified in the last 7 days (use file timestamps)
- Count total notes per category

### 2. Generate review

```markdown
# Weekly Review — [Date Range]

## 呢個禮拜學咗咩

[List the notes created/updated this week with one-line summaries]

## 知識地圖

| Category        | Total Notes | This Week | Trend    |
| --------------- | ----------- | --------- | -------- |
| AI Models       | X           | +Y        | 📈/📉/➡️ |
| CS Fundamentals | X           | +Y        |          |
| Claude Code     | X           | +Y        |          |
| Reflections     | X           | +Y        |          |

## 做得好嘅

- [What learning patterns are working well]

## 可以改進

- [Gaps, areas with no notes, topics started but not deepened]

## 值得 Revisit

[Notes from 2+ weeks ago that connect to this week's learning]

- [[old-note]] — connects to this week's [[new-note]] because...

## 下週建議

1. [Specific suggestion based on current trajectory]
2. [Gap to fill]
3. [Connection to explore]
```

### 3. Update reflections

Save the review to `~/notes/reflections/week-YYYY-WNN.md`
Update `~/notes/INDEX.md`

## Rules

- Be honest. "你呢個禮拜冇點寫筆記" is valid feedback.
- Don't invent fake progress. Only report what actually exists.
- Keep suggestions to 3 max. Actionable, not aspirational.
- Compare to previous weekly reviews if they exist — show growth trajectory.
