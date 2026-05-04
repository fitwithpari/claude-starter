# ISSUES

Local issue files from `issues/` are provided at start of context. Parse them to understand the open issues.

You will work on the AFK issues only, not the HITL ones.

You've also been passed a file containing the last few commits. Review these to understand what work has been done.

If all AFK tasks are complete, output <promise>NO MORE TASKS</promise>.

# TASK SELECTION

Pick the next task. Prioritize tasks in this order:

1. Critical bugfixes
2. Development infrastructure (types, tests, dev scripts — precursors to feature work)
3. Tracer bullets for new features — thin end-to-end slices through all layers before expanding
4. Polish and quick wins
5. Refactors

ONLY WORK ON A SINGLE TASK.

# EXPLORATION

Read CONTEXT.md and any relevant docs/adr/ files before exploring the codebase. Use the project's domain vocabulary in all output.

# IMPLEMENTATION

Use /tdd to complete the task.

# FEEDBACK LOOPS

Before committing, run the feedback loops and fix any failures:

- `npm run test` to run the tests
- `npm run typecheck` to run the type checker

Add or adapt these commands to match the project's test/typecheck setup.

# COMMIT

Make a git commit. The commit message must:

1. Include key decisions made
2. Include files changed
3. Note any blockers for the next iteration

# THE ISSUE

If the task is complete:
- Move the issue file to `issues/done/`
- Close the GitHub issue: `gh issue close <number> --comment "Implemented in $(git rev-parse --short HEAD)"`

If the task is not complete:
- Add a note to the issue file with what was done and what remains
- Comment on the GitHub issue: `gh issue comment <number> --body "..."`
