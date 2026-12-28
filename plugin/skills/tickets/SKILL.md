---
description: Create the board tickets and wiki pages for an approved Kovnica design.
argument-hint: "[work name under docs/kovnica]"
disable-model-invocation: true
model: sonnet
---

# From design to tickets

The work name is what the user typed after the command.

Kovnica documents are Markdown files. Their names here leave out the ending `md`. Always keep it in the real file name.

1. Read `docs/kovnica/<name>/status`. If it has no `Design: approved` line, stop and say that `/kovnica:design` comes first.
2. Find the board and wiki tools in this session. If there are none, say so, suggest `/kovnica:setup`, and stop. The files in `docs/kovnica` stay valid without a board.
3. Ask which board project and wiki space to use, unless `docs/kovnica/config` already says. Save the answer there.
4. Show the user what will be created or changed. Name the project and space, and list all of these:
   - one epic, and one ticket for each task in `plan`
   - one page each for the PRD, the decisions and the plan
   - a link between two tickets for each dependency in `plan`
   - a link from the epic and each ticket to the source file on the code host and to the matching page. Leave out the file link if the file is not on the default branch there. If the file is there but does not contain that task yet, leave out that ticket's file link. Name each link you leave out and why.
   - a move to the board's done status for each task whose pull request is merged, as the code host shows it. If a task has no pull request but its work log or the default branch suggests that it is finished, list it separately with what you found, and ask whether to move it too.

   Continue only after a yes.
5. Give the `kovnica:scrum-master` agent the paths, the project, the space, the site ID that the board tools use, and the approved list, including the links and the status changes. Do not narrow the list.
6. Check the result against the files. Read each ticket and page once, and look for shortened text, changed characters or facts, missing links and wrong statuses. Send all differences back to the agent in one message, then check those items again. Report what is still wrong instead of calling it done.
7. Write the key of the epic and the addresses of the pages in `status`, so that the next run finds them without a search.
8. Report the links it created, and anything that failed. Tickets that already have a key in `plan` are updated, never created twice.

## Asking the user

Ask one question at a time and wait for the answer. If this session has a tool that shows a question with options to pick, use it. Otherwise number the options. Put the one you recommend first and say why in a few words. The user can always answer in their own words.

For an approval, offer to approve, to change something or to stop, and recommend none of them. Picking "approve" is an explicit yes. No answer, or an answer to a different question, is not.

## End of the run

These three lines close a run. A message that asks a question is not the end, so leave them out there and write them after the last answer. Keep the bullets and the bold labels, name one step under "Next", and write nothing after it. After an early stop, "Next" names what removes the cause.

- **Result:** what was done, or why it stopped, in one sentence.
- **Open:** links and items that are missing or wrong, or "nothing".
- **Next:** `/kovnica:build <name>`, and nothing else.
