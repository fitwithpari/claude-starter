# Create Prompt — Reference

Context blocks and output format patterns. Paste verbatim into generated prompts — do not paraphrase.

Fill in each block with your project's specifics before using /create-prompt.

---

## CONTEXT BLOCKS

### PRODUCT
```
[Fill in: what the product is, what it does, price if relevant, key value prop]
```

### TARGET
```
[Fill in: who the target customer is, their context, goals, fears, price sensitivity, discovery channel]
```

### PERSONA
```
[Fill in: composite target customer persona with name, age, city, job, family situation, prior attempts, skepticism, language style, device]
```

### DESIGN
```
[Fill in: design system — fonts, colors, spacing, motion rules, layout constraints]
```

### STACK
```
[Fill in: framework, styling, fonts, hosting, IaC, region, domain, tests, key decisions]
```

### GUARDRAILS
```
[Fill in: what agents must never do or say — medical claims, fake testimonials, positioning violations, banned words, etc.]
```

---

## OUTPUT FORMAT PATTERNS

### PASS/FAIL checklist (for technical review agents)
```
For each item: PASS / FAIL / WARN + one line of detail.

Summary:
- Critical failures (block ship):
- Warnings:
- Overall: READY / NEEDS FIXES
```

### Structured table (for spec compliance agents)
```
| # | Section | Status | Notes |
|---|---------|--------|-------|
| 1 | ... | ✓ PASS / ✗ FAIL | one line |

Overall: READY / NEEDS WORK / CRITICAL GAPS
```

### Narrative + scoring (for persona / marketing agents)
```
Section-by-section reaction in first person.
Lean-in moment: [quote]
Drop-off risk: [specific section or line]
Top 3 unresolved questions: [numbered]
Booking likelihood: X/10 — [one sentence]
The one thing missing: [specific, actionable]
```

### Bullet report (for one-off prompts)
```
Finding 1: ...
Finding 2: ...
Recommendation: ...
```

---

## SAVE LOCATIONS

| Type | Directory | Filename convention |
|------|-----------|---------------------|
| Review agent | `review/agents/` | `<topic>.md` |
| Skill | `.claude/skills/<skill-name>/` | `SKILL.md` |
| One-off | Not saved | Output to conversation |

After saving a review agent, add a commented-out line to `review/run.sh`:
```bash
# run_agent "Agent Label" "$SCRIPT_DIR/agents/<topic>.md"
```
Uncomment when ready to include in the pipeline.
