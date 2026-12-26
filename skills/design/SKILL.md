---
description: Turn an approved Kovnica scope into architecture decisions, a Well-Architected review and a delivery plan. Use after the scope gate is approved.
argument-hint: "[work name under docs/kovnica]"
---

# From scope to approved design

Work name: $ARGUMENTS

If no name was given, list the folders in `docs/kovnica` whose scope is approved and ask which one.

1. Read `docs/kovnica/<name>/status.md`. If it has no `Scope: approved` line, stop and say that `/kovnica:intent` comes first.
2. Start the `kovnica:architect` agent. Give it the path of `prd.md` and the templates `${CLAUDE_SKILL_DIR}/templates/adr.md` and `${CLAUDE_SKILL_DIR}/templates/plan.md`. It writes numbered files in `adr/`, and `plan.md`.
3. The agent may return questions that only the user can answer. Ask them one at a time, then send the answers back to it.
4. Check the result yourself: every acceptance criterion appears in at least one task, and no task depends on itself through others. Send gaps back once.
5. Show the user each decision in one line, the high risks, the number of tasks and the estimated cloud cost. Ask whether they approve the design.

When the user approves, add `Design: approved by <name>, <date>` to `status.md` and say that `/kovnica:tickets <name>` is next. Only an explicit yes from the user in this conversation counts.
