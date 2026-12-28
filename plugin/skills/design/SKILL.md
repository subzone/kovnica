---
description: Turn an approved Kovnica scope into architecture decisions, a Well-Architected review and a delivery plan. Use after the scope gate is approved.
argument-hint: "[work name under docs/kovnica]"
model: sonnet
---

# From scope to approved design

The work name is what the user typed after the command.

If no name was given, list the folders in `docs/kovnica` whose scope is approved and ask which one.

Kovnica documents are Markdown files. Their names here leave out the ending `md`. Always keep it in the real file name.

1. Read `docs/kovnica/<name>/status`. If it has no `Scope: approved` line, stop and say that `/kovnica:intent` comes first.
2. Give the path of `prd` to the `kovnica:architect` agent. It writes numbered files in `adr/`, and `plan`.
3. The agent may return questions that only the user can answer. Ask them, then send the answers back to it.
4. Check the result yourself: every acceptance criterion appears in at least one task, no task depends on itself through others, and `plan` agrees with the files in `adr/`. Send gaps back once.
5. Show the user each decision in one line, the high risks, the number of tasks and the estimated cloud cost. Ask whether they approve the design. If they want a change, send it to the `kovnica:architect` agent, check the result as in step 4 and ask again. Never edit the decisions or `plan` yourself, even for a small change, so that the review, the threats and the tasks still fit together.

When the user approves, add `Design: approved by <name>, <date>` to `status`, and change the status in each file in `adr/` from "proposed" to "accepted". That is the only edit you make there. Only an explicit yes from the user in this conversation counts.

## Asking the user

Ask one question at a time and wait for the answer. If this session has a tool that shows a question with options to pick, use it. Otherwise number the options. Put the one you recommend first and say why in a few words. The user can always answer in their own words.

For an approval, offer to approve, to change something or to stop, and recommend none of them. Picking "approve" is an explicit yes. No answer, or an answer to a different question, is not.

## End of the run

These three lines close a run. A message that asks a question is not the end, so leave them out there and write them after the last answer. Keep the bullets and the bold labels, name one step under "Next", and write nothing after it. After an early stop, "Next" names what removes the cause.

- **Result:** what was done, or why it stopped, in one sentence.
- **Open:** high risks and open questions, or "nothing".
- **Next:** `/kovnica:tickets <name>` if a board tool is available, or `/kovnica:build <name>` to start without a board.
