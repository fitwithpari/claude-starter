# Review Agents

Add one `.md` file per review domain. Each file is a structured agent prompt.

Use `/create-prompt` to generate a new agent with project context pre-embedded.

## Structure of each agent file

```
[ROLE]
One sentence: who is this agent, what is their domain expertise.

[PROJECT CONTEXT]
Paste relevant context blocks (product, target user, design system, tech stack).

[TASK]
Numbered checklist of what to review. Specific, testable items.

[OUTPUT FORMAT]
PASS / FAIL / WARN + one line of detail per item.
Summary: critical failures, warnings, overall READY / NEEDS FIXES.

[GUARDRAILS]
What this agent must never do or say.
```

## Activating an agent

1. Create `review/agents/<topic>.md`
2. Uncomment the corresponding `run_agent` line in `review/run.sh`
