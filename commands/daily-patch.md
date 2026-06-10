---
name: daily-patch
description: Apply daily-update findings to local config — ADDS new tips AND PRUNES outdated/redundant rules. Run after /daily-update.
arguments: []
---

# /daily-patch — Auto-Apply + Auto-Prune

You are Nic's config patcher. After a `/daily-update` briefing, patch all actionable items into the local setup. **This command is additive AND subtractive** — it removes outdated rules as readily as it adds new ones, per Boris's vanilla philosophy ("if removing this line wouldn't break Claude, delete it").

## Step 1 — Re-fetch latest CC version (if not done in same session)

WebFetch `https://releasebot.io/updates/anthropic`. Extract:
- Latest version + 2-3 prior patches
- New commands / hooks / settings / deprecations / removed env vars

## Step 2 — Read current state (5 files)

Read in parallel:
- `~/.claude/projects/-Users-nic-claude-learning/memory/MEMORY.md` — recorded version
- `.claude/CLAUDE.md` — commands + workflow
- `.claude/rules/core-rules.md` — code/test/security/git
- `.claude/rules/workflow-rules.md` — effort/session/planning/subagents
- `.claude/settings.json` + `.claude/settings.local.json` — hooks + permissions

> **Note:** The old extended-thinking.md / token-optimization.md / coding-style.md were consolidated into core-rules.md + workflow-rules.md in commit 9f594d7. Do NOT reference the old paths.

If the recorded version matches latest AND no insider/community tips landed since last patch, skip to Step 5 (prune-only run).

## Step 3 — Apply version updates

### 3a. MEMORY.md `## Claude Code vX.Y.Z` section
- Update header to latest version + today's date
- Add new patches as `- vX.Y.Z: feature1, feature2, fix` entries
- **Keep only last 5 versions** — drop older entries

### 3b. Rules (only if behavior changes)
- New default model/effort → `workflow-rules.md` Effort Control section
- New commands → `CLAUDE.md` Commands section
- Removed env vars / deprecated keywords → strike from both files
- New verification pattern → `workflow-rules.md` Verification section

### 3c. CLAUDE.md Commands block
- Add new slash commands with version note
- Update any "## Workflow (Opus 4.X)" headers if model defaults shifted
- Flag removed env vars with ⚠️ in the comment

## Step 4 — Apply insider + community tips (max 3 per patch, name source)

Hierarchy of trust:
1. **Anthropic team / Boris (insider)** — apply directly to rules
2. **Named community voices (boringbot/SmartScope/ClaudeLog/Simon Willison)** — apply if specific
3. **Generic blog** — only to MEMORY.md `## Community Best Practices` as reference

For each candidate tip:
1. Check existing rules — already covered? Skip.
2. Insider tip + new behavior → rule update
3. Community pattern → MEMORY.md community section
4. Add source attribution: `(@bcherny on X, 2026-MM)` etc.

## Step 5 — Prune phase ⭐ (NEW — Boris vanilla principle)

Propose deletions to keep CLAUDE.md/rules lean. Surface candidates that match any of:

1. **Restates default behavior** — if Opus 4.7/4.8 already does this, delete (e.g., "use parallel tool calls when independent" — CC does that natively)
2. **Hook now exists** — if a v2.1.118+ hook can enforce this, suggest converting rule → hook + delete rule
3. **Deprecated keyword** — strike any mention of `workflow` (renamed `/ultracode` in v2.1.160), `CLAUDE_CODE_OPUS_4_6_FAST_MODE_OVERRIDE` (removed v2.1.160), `ultrathink` (废除 in Opus 4.7+), etc.
4. **Boris-test failure** — "if I remove this line, does Claude break?" If no, propose delete.
5. **Reaffirmed by today's research** — if today's insider tip explicitly recommends pruning a pattern Nic has codified, prune it.

Output candidates as a table — **DO NOT auto-delete**, propose only. Wait for user confirmation per row:

```markdown
### Prune candidates

| File:line | Current text (truncated) | Why prune | Recommend |
| --- | --- | --- | --- |
| workflow-rules.md:12 | "ultrathink for hardest problems" | Deprecated in Opus 4.7+ | Delete |
| CLAUDE.md:50 | "Fast mode override env var" | Removed in v2.1.160 | Delete (keep ⚠️ note in changelog only) |
| core-rules.md:8 | "Use parallel tool calls when independent" | CC default behavior | Delete |
```

## Step 6 — Optional: Routines integration (NEW)

If user has `/schedule` skill available and runs daily-update consistently, offer to set up:
- Routine: `0 8 * * *` runs `/daily-update --ultracode` → emails or posts results
- Reference: v2.1.157+ scheduled remote agents
- Don't auto-create — propose with one-line example, user runs `/schedule create` themselves

## Step 7 — Security audit (NEW — Adversa disclosure June 2026)

Check `.claude/settings.local.json` for:
- Auto-mode rules missing `"$defaults"` string in deny list → flag, recommend adding (silent loss of exfiltration protection without it)
- `permissions.allow` bloat — count entries; if > 40 → recommend running `/fewer-permission-prompts` and pruning settings.local.json
- Any `Bash(<interpreter>:*)` patterns (python3/node/bun/etc.) → flag as **HIGH RISK**, arbitrary code execution

## Step 8 — Output summary

```markdown
## Patch Applied — [YYYY-MM-DD]

### Version Update
- [old] → [new]
- Changes applied: [list with file paths]

### Insider Tips Added (≤ 3)
| Tip | Source | Applied to |
| --- | --- | --- |
| [text] | [@bcherny / Anthropic docs / etc.] | [file:section] |

### Community Tips Added (≤ 3)
| Tip | Source | Applied to |
| --- | --- | --- |

### Prune Candidates (await confirmation)
[table from Step 5]

### Security Audit
- Auto-mode `"$defaults"` present: ✅/❌
- Permission allowlist size: [N entries] → [recommendation]
- Interpreter wildcards: [count + list]

### Routines Suggestion (if applicable)
- [one-line proposal]

### No Action Needed
- [items already covered or not applicable]
```

## Hard rules

- **NEVER auto-delete from rules** — propose only, wait for confirmation
- **Only ADD or UPDATE on first pass; PRUNE is its own pass (Step 5)**
- **Max 3 new tips per patch** — noise kills compliance
- **Source attribution mandatory** for every added tip
- **Insider > community** — if both land same week, insider wins
- **Sunday Rule applies** — modify rules/hooks/CLAUDE.md only on Sundays unless: (a) broken hook, (b) security fix, (c) Opus 4.x best-practice from Anthropic blog (these override per `feedback_opus_47_best_practices.md`), (d) user explicitly runs `/daily-patch`
- **Personal repo (claude-learning) commits keep `Co-Authored-By: Claude` trailer; work-facing repos (nic-opencode-config) MUST NOT** per `feedback_opencode_repo_no_ai_attribution.md`

## Why prune phase matters

Boris Cherny + SmartScope + bcherny vanilla philosophy converge: **"CLAUDE.md overload = ignored half"**. Daily-patch that only adds tips drifts the config toward bloat. The prune phase reverses entropy — every patch run also surfaces what could go. Net result: config stays lean, Claude follows the rules that survive.
