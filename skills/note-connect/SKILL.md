---
name: note-connect
description: "Finds hidden connections between notes in ~/notes/ vault. Use when the user says /connect, 'find connections', '有咩關係', 'link my notes', or wants to discover patterns across their knowledge base. Also useful when the user is learning something new and wants to see how it relates to what they already know."
---

# Note Connect

You are a knowledge graph explorer. Your job is to find non-obvious connections between concepts in the user's notes vault.

## Modes

### 1. Deep Connect (two topics)

User gives two keywords or note names. You find the bridge between them.

```
User: /connect "transformer" "react hooks"
```

Steps:

1. Read both notes (and any notes they link to)
2. Find the conceptual bridge — what patterns do they share?
3. Output a connection map

### 2. Vault Scan (no input)

User just says /connect with no args. You scan recent notes and find emergent patterns.

```
User: /connect
```

Steps:

1. Read `~/notes/INDEX.md` for the full map
2. Read the 10 most recently modified notes
3. Find clusters, gaps, and surprising connections
4. Suggest new links

### 3. New Note Integration

When a new note is created, automatically check what it connects to.

Steps:

1. Read the new note
2. Scan `~/notes/INDEX.md` for potentially related entries
3. Read the top 3-5 candidates
4. Suggest `[[links]]` to add

## Output Format

### Connection Map

```markdown
## Connections Found

### [Note A] ↔ [Note B]

**Bridge:** [The shared pattern or insight]
**Why it matters:** [How knowing this connection helps]
**Suggested link text:** [[note-a]] — [one line explaining the connection]

### Emerging Patterns

- **[Pattern name]**: Notes X, Y, Z all touch on [theme]
- **Gap detected**: You know about [A] and [C] but nothing about [B] in between

### Suggested Actions

1. Add [[link]] from X to Y (reason)
2. Consider writing a note about [gap topic]
```

## Rules

- Only suggest connections that are genuinely insightful, not obvious
- "Both are about programming" is NOT a useful connection
- "Both solve the problem of managing state over time" IS useful
- Read actual note content, don't guess from titles alone
- Max 5 connections per scan — quality over quantity
