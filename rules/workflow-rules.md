# Workflow Rules (always loaded)

## Effort Control (Opus 4.7/4.8)
- /effort xhigh (default as of v2.1.112, reaffirmed for Opus 4.8 in v2.1.154): strong autonomy, recommended for most agentic coding
- Opus 4.8 Fast mode = 2x standard rate for 2.5x speed (v2.1.154)
- /effort high: balances intelligence/cost, good for concurrent sessions
- /effort medium: cost/latency-sensitive or tightly scoped work
- /effort low: typo, rename, one-liner
- /effort max: hard problems only — shows overthinking & diminishing returns
- Fixed thinking budgets not supported — use adaptive prompts: "think carefully step-by-step"
- Deepen thinking: "Think carefully step-by-step; this is harder than it looks"
- Shorten thinking: "Prioritize responding quickly rather than thinking deeply"
- Proactively suggest effort adjustment if task complexity mismatches level

## Session Discipline
- /clear per task, never /compact
- Enforce no-compact via PreCompact hook (exit code 2 = block) in settings.local.json
- Large task output → save to file → /clear → read back
- Simple Q&A → suggest Claude.com Sonnet chat

## Planning (Adaptive in Opus 4.7)
- Opus 4.7 uses adaptive thinking — judges per-step whether to think; less need for forced plan mode
- Still use Shift+Tab plan mode for: 5+ files, architecture, security-critical, multi-system migration
- Deepen via prompt language ("think carefully step-by-step") instead of fixed thinking budgets


## Upfront Task Specification (Opus 4.7/4.8)
- First turn must carry: intent + constraints + acceptance criteria + file locations
- Batch questions — each extra user turn adds reasoning overhead
- Ambiguous multi-turn prompts degrade quality vs one well-specified request
- If user's ask is under-specified, ask ALL clarifying questions in one batch before starting

## Verification
- Before commit: tests pass, build passes, no lint errors, coverage maintained
- After each phase: verify changes match intent, no regressions
- **Show evidence, don't assert** — paste raw test output / command output / screenshot；唔好淨係話「done」or「tests pass」 (smartscope.blog 2026-06)

## Subagent Dispatch
- Opus 4.7 is more judicious about delegation — explicitly request parallel dispatch when fanning out
- E.g. "spawn 3 explorer agents in parallel, one per module" (don't assume it will)
- Pass objective + query (not just query) to subagents
- One input, one output per agent — output to file
- Explorer=Haiku, TDD/Review/BuildFix=Sonnet, Architecture=Opus
- Always review subagent output before integrating
- Whitelist allowedTools in agent frontmatter — omitting = inherit ALL tools incl. MCP
- Include memory instructions in agent frontmatter so subagents record discovered patterns
- Consider per-agent PreToolUse hook in frontmatter for Bash whitelisting (Explorer/TDD/Review)

## Opus 4.7/4.8 Tendencies (prompt adjustments)
- **Less verbose by default** — state length explicitly if needed ("under 100 words", "3 bullets")
- **Calls tools less, reasons more** — if tool use matters, say "use Grep to verify" explicitly
- **More judicious subagent spawning** — explicitly request parallel when beneficial
- **Use positive voice examples** — "respond like X" beats "don't respond like Y"
- **Auto mode** (Shift+Tab, Max users): trust model to run long tasks with full upfront context


## Dynamic Workflows (/effort ultracode)
- Reserve for 500+ file migrations, security audits, cross-cutting refactors — overkill for regular features
- Always cap tokens explicitly: "use 10k tokens" — without cap, orchestration overhead exceeds return (@bcherny)
- Adversarial reviewer is built-in: Claude writes its own orchestration script + independent review pass → converge
- Prefer Opus 4.8 Fast mode to offset cost (2x rate, 2.5x speed)

## Long-Running Processes
- Use `Monitor` tool (v2.1.98) to stream background script events — don't poll
- Example: micro-frontend dev server, long test runs, deploy scripts

## Tool-Building Focus ⭐
- When building CLI tools, prefer Claude Agent SDK (Python/TS) for production-grade
- Pattern: custom MCP in-process tools > separate MCP processes for simplicity
- Each tool: README.md, verification criteria, shareable with team

## Real-Time Config Changes
- Apply workflow/config/hooks/rules/CLAUDE.md changes immediately when Nic asks — no day-of-week gate
- If a change needs a CC restart / reload to take effect, finish the edit then remind Nic to restart
- (Replaced the old "Sunday Rule" 2026-06-04 — Nic 要實時改)
