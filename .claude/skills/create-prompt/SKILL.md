---
name: create-prompt
description: Generate a fully structured agent prompt pre-loaded with this project's context. Use when building a new review agent, skill, or one-off prompt — avoids repeating product, persona, design, and guardrail context by hand.
---

# Create Prompt

Generates ready-to-use agent prompts with project context embedded automatically.

## Process

### 1. Collect intent
Ask the user two questions (together):
- What should this agent/prompt do? (one sentence)
- What type? **A** — review agent (saved to `review/agents/`) · **B** — skill (saved to `.claude/skills/`) · **C** — one-off prompt (output only, not saved)

### 2. Select context blocks
Read `REFERENCE.md` in this skill directory. Based on the intent, choose which blocks to embed:

| If the agent touches… | Include block |
|-----------------------|---------------|
| Any page or copy | `PRODUCT`, `TARGET`, `GUARDRAILS` |
| Visual / UI / design | `DESIGN` |
| User experience / conversion | `PERSONA` |
| Technical / code quality | `STACK` |
| All review agents | `PRODUCT` + `TARGET` + `GUARDRAILS` always |

### 3. Generate the prompt

```
[ROLE]
One sentence: who is this agent, what is their domain expertise.

[PROJECT CONTEXT]
Paste selected context blocks from REFERENCE.md verbatim.

[TASK]
Numbered checklist of what to do. Specific, unambiguous.

[OUTPUT FORMAT]
Exact format to return results.

[GUARDRAILS]
What this agent must never do or say.
```

### 4. Review and save
Show the generated prompt. Ask:
- Does this cover the intent? Anything to add or remove?
- Confirm save location

On approval: write the file. For review agents, also add a commented-out line to `review/run.sh`.

## Notes
- Keep prompts under 120 lines.
- One prompt = one job.
- Populate `REFERENCE.md` with your project's context blocks before using this skill.
