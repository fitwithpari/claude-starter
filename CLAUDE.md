@AGENTS.md
@STATE.md

## Skill routing

When the user's request matches an available skill, invoke it via the Skill tool. When in doubt, invoke the skill.

Key routing rules:
- Before building anything new → invoke /grill-me (resolve design decisions first)
- Writing a spec → invoke /to-prd
- Breaking spec into issues → invoke /to-issues
- Implementing an issue → invoke /tdd
- Triaging issues → invoke /triage
- Debugging a bug → invoke /diagnose
- Architecture review → invoke /improve-codebase-architecture
- First-time project setup → invoke /setup-matt-pocock-skills
- Building a new skill → invoke /write-a-skill
- Save session state → invoke /done (global)
- Resume session → invoke /continue (global)

## Agent skills

### Issue tracker

Issues live as GitHub issues. See `docs/agents/issue-tracker.md`.

### Triage labels

Five canonical roles: needs-triage, needs-info, ready-for-agent, ready-for-human, wontfix. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context repo. See `docs/agents/domain.md`.
