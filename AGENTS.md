# Read the docs before coding

Before writing any code that uses a framework, library, or runtime, read the relevant documentation in `node_modules/<pkg>/dist/docs/` or the official docs. APIs and conventions change. Heed deprecation notices.

# Workflow

This repo uses a structured AI-assisted development loop:

1. `/grill-me` — resolve design decisions before touching code
2. `/to-prd` — write the spec as a GitHub issue
3. `/to-issues` — break the spec into AFK + HITL vertical slices
4. `/triage` — move issues through the state machine; post Agent Briefs for AFK issues
5. `/tdd` — implement each AFK issue red-green-refactor
6. `bash review/run.sh <file>` — run the review pipeline before shipping
7. `/done` — commit STATE.md at session end
