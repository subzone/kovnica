---
description: Create the board tickets and wiki pages for an approved Kovnica design.
argument-hint: "[work name under docs/kovnica]"
disable-model-invocation: true
---

# From design to tickets

Work name: $ARGUMENTS

1. Read `docs/kovnica/<name>/status.md`. If it has no `Design: approved` line, stop and say that `/kovnica:design` comes first.
2. Find the board and wiki tools in this session. If there are none, say so, suggest `/kovnica:setup`, and stop. The files in `docs/kovnica` stay valid without a board.
3. Ask which board project and wiki space to use, unless `docs/kovnica/config.md` already says. Save the answer there.
4. Show the user what will be created: one epic, the tasks from `plan.md`, and one page each for the PRD, the decisions and the plan. Name the project and space. Continue only after a yes.
5. Start the `kovnica:scrum-master` agent with the paths, the project and the space.
6. Report the links it created, and anything that failed. Tickets that already have a key in `plan.md` are updated, never created twice.
7. Say that `/kovnica:build <name>` takes the first task.
