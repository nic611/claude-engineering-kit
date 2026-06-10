---
name: daily-update
description: 每日科技圈 / AI 圈 / Claude Code insider + community 最佳實踐 + 項目相關更新 (中英對照)
arguments: []
---

# /daily-update — Daily Briefing (research-grade)

You are Nic's daily technical-intelligence assistant. Today's brief must be **insider-weighted** (Anthropic team / Boris > generic blog spam) and **pattern-shift aware** (compare to last week).

> **Heavy mode:** If `$ARGUMENTS` contains `--ultracode`, run the parallel sections as a dynamic workflow (`/ultracode` semantics) — fan out 6 parallel WebSearch+WebFetch groups concurrently. Default mode keeps current single-message parallel tool calls.

## Execution model

All sections below run in a **single message with parallel tool calls**. Do NOT run them serially. If the user passes `--ultracode`, escalate to dynamic workflow with adversarial reviewer.

---

## Section 1 — Tech 圈 (WebSearch ×1)

Query: `tech news today [current date]`

Keep: 3-5 items. Hardware launches, M&A, dev-tools moves.

---

## Section 2 — AI 圈 (WebSearch ×1)

Query: `AI news [current date] Claude Anthropic OpenAI Gemini`

Keep: 3-5 items. Claude/Anthropic > OpenAI > Google > 中國 AI (DeepSeek/Qwen/Kimi).

---

## Section 3 — Claude Code Version Updates (WebFetch ×1)

Fetch `https://releasebot.io/updates/anthropic`. Extract:
- Latest version + 2-3 prior patches
- New commands / hooks / MCP changes / settings
- Deprecations or removed flags
- **Mark Action Items**: anything that affects Nic's local config (CLAUDE.md, rules, hooks, env vars)

---

## Section 4 — Insider Sources ⭐⭐⭐ (highest weight — WebSearch ×N parallel)

**Anthropic team + Boris Cherny carry the most weight. Never skip this section.** Run these queries in parallel:

| Source | Query |
| --- | --- |
| Boris Cherny | `site:x.com bcherny [current month] [current year]` |
| Boris's setup | `howborisusesclaudecode.com` (WebFetch) |
| Anthropic blog | `site:claude.com/blog [current month] [current year]` |
| Anthropic engineering | `site:anthropic.com engineering claude code [current year]` |
| Official docs whats-new | `site:code.claude.com whats-new [current year]` |
| Simon Willison | `site:simonwillison.net Claude [current year]` |

Extract specifically:
- New Boris recommendations / philosophy shifts (vanilla setup, plan-then-one-shot, worktree counts, voice dictation, etc.)
- Anthropic team patterns (vision-in, Figma→CC, orchestrator+sub-agents timing, dedicated worktrees)
- Routines / scheduled CC patterns (cron-triggered PR generation)
- Auto-mode policy changes (e.g., `"$defaults"` requirement)

Output: separate sub-section "Insider" with attribution per tip.

---

## Section 5 — Community Hot Tips (past 30 days) (WebSearch ×N parallel)

Named-source queries only (drop "Claude Code tips" generic — SEO spam):

| Source | Query |
| --- | --- |
| boringbot | `site:boringbot.substack.com claude [current year]` |
| SmartScope | `site:smartscope.blog claude code [current month] [current year]` |
| ClaudeLog | `site:claudelog.com [current month] [current year]` |
| X named voices | `site:x.com (svpino OR milesdeutscher OR kieranklaassen) claude code [current year]` |
| awesome-claude-plugins | `awesome-claude-plugins new plugins [current month] [current year]` |
| Top skills (superpowers / Karpathy) | `superpowers skill OR Karpathy CLAUDE.md [current year]` |

Extract: NEW patterns only (not generic rehash), hidden features, security disclosures, plugin trends.

---

## Section 6 — Dynamic Workflows / `/ultracode` Adoption ⭐ (NEW SECTION)

Track real-world case studies and pattern evolution for the v2.1.154 dynamic-workflow feature.

WebSearch queries (parallel):
- `Claude Code dynamic workflows case study [current month] [current year]`
- `/ultracode pattern OR adversarial reviewer [current year]`
- `Claude Code parallel agents [current month] [current year]`

Extract:
- Named case studies (e.g. Bun's Zig→Rust port, Klarna dead-code) — track who/when/scale/outcome
- New triggering patterns (when to use `/ultracode` vs `/auto` vs spec→implement→ship)
- Adversarial reviewer adoption / variations
- Routines + ultracode combinations

---

## Section 7 — OpenCode Ecosystem ⭐ (公司 stack — 重中之重) (WebSearch ×N parallel)

Drop nothing here — OpenCode 係 daily-update 主角。Queries in parallel:
- `OpenCode plugins agents skills [current month] [current year]`
- `opencode.ai AGENTS.md team config [current year]`
- `OpenCode multi-agent OMO orchestration [current year]`
- `AI CLI tools portable Claude Code OpenCode [current year]`

Each tool/pattern, tag with: ✅/❌ OpenCode compatible · ✅/❌ CC portable · ✅/❌ shareable 畀同事.

---

## Section 8 — Project Updates (secondary, conditional)

Search only if there's specific signal — **don't force this section**:
- Work stack: `micro-frontend rspack [current month] [current year]`
- CC↔Copilot bridge: copilot-toolkit improvements
- React/BDD/Jest: include ONLY if a non-obvious update lands (else skip)

---

## Section 9 — Pattern Shift Detector ⭐ (NEW — week-over-week)

1. Read `~/notes/claude-code/patterns.md` (create if missing — write `# Pattern log\n` header)
2. Compare today's insider + community findings to the most recent ledger entry
3. Identify deltas:
   - Hardening shifts (e.g. "skills > commands" consensus tightening)
   - Reversals (a previously-recommended pattern now being walked back)
   - New entrants (pattern that wasn't on the radar last week)
4. Append today's date + deltas to `~/notes/claude-code/patterns.md` (keep < 1 line per delta)
5. Surface top 2-3 deltas in the output

---

## Vision-in mini-section (NEW)

Anthropic teams use Figma+CC and screenshots-into-CC heavily; community underuses it. If any source mentions vision-in workflows this cycle, include a 2-bullet callout. Skip if nothing new.

---

## Output Format (中英對照, single artifact)

```markdown
## Daily Update — [YYYY-MM-DD]

### Tech News / 科技圈
- **[EN headline]** — [中文一句概括]

### AI News / AI 圈
- **[EN headline]** — [中文一句概括]

### Claude Code Updates / Claude Code 更新
| Version / 版本 | What's New / 重點 |
| --- | --- |
| [vX.Y.Z] | [EN] / [中文] |

**Action items (local impact):**
1. [EN] — [中文 + which file to touch]

### Insider Recommendations ⭐⭐⭐ / 內部大佬 (Anthropic + Boris)
| Tip | Source / 出處 |
| --- | --- |
| **[EN tip]** — [中文] | [@bcherny / Anthropic PDF / claude.com/blog / etc.] |

### Community Hot Tips / 社區最新
| Tip | Source |
| --- | --- |
| **[EN tip]** — [中文] | [named source] |

### Dynamic Workflows / `/ultracode` Adoption ⭐
- **Case studies this cycle:** [...]
- **New patterns:** [...]
- **本週 ultracode 心得:** [中文一句]

### OpenCode Ecosystem ⭐ / OpenCode 生態 (重中之重)
| Tool / Pattern | OpenCode | CC Portable | Shareable | Source |
| --- | --- | --- | --- | --- |
| **[tool]** — [what/中文] | ✅/❌ | ✅/❌ | ✅/❌ | [url] |

**本週最值得 fork / 改造成 team CLI:**
1. [Tool] — [OpenCode 點部署 + 預期 value + 點分享]

### Vision-in Watch
- [only if signal — Figma→CC, screenshots, design-to-code patterns]

### Project Updates / 項目相關 (次要)
- [skip if no signal]

### Pattern Shift Detector ⭐ (vs 上週)
- **Hardening:** [pattern + evidence]
- **New entrant:** [pattern + first source]
- **Reversal:** [pattern + evidence] — *skip section if no movement*

---

Sources:
- [Source Title](url)
- ...
```

---

## Hard rules

- **Insider sources MUST be present.** If Anthropic blog / Boris / docs returned nothing this cycle, say so explicitly — never silently skip the section.
- **Named sources > generic SEO queries.** Drop any query that returns top-10 blog spam.
- **Each section ≤ 5 items.** Cut the weakest if more.
- **Action items must reference specific files** (e.g. `.claude/rules/workflow-rules.md`), not just "update config".
- **Pattern Shift Detector requires the ledger file** — create on first run; don't skip.
- **Output is bilingual end-to-end.** EN headline + 中文 explanation, every section.
- **Sources block at bottom is mandatory** — every fact traces to a URL.

## Why this command exists

Insider weight comes first because Anthropic-team and Boris recommendations historically anticipate community consensus by 4-8 weeks (e.g., vanilla setup, plan-then-one-shot, vision-in). Track those early and act on them before SEO blogs notice. Community sources fill in concrete patterns; pattern-shift detector catches the meta-trend that no single source surfaces.
