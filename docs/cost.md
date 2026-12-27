---
title: Models and cost
description: Which model each part uses, what the test runs cost, and how to spend less.
---

# Models and cost

Kovnica itself is free. It uses tokens from your Claude plan or API account in two places: the agents and your main conversation.

## Which model does what

| Model | Used for |
| --- | --- |
| Haiku | Tickets, running commands, synthetic users |
| Sonnet | Requirements, screens, code, pipelines, automated and manual tests |
| Opus | Architecture, code review, security |

A developer moves to Opus only after two failed fixes of the same check. Your **main conversation** can cost more than the agents, so the commands treat it in two ways:

| Command | Main conversation |
| --- | --- |
| setup, design, tickets, build | Asks for Sonnet |
| next, intent, verify, release | Keeps the model you chose |

Sonnet applies when you type the command, and only [until Claude ends its turn](https://code.claude.com/docs/en/skills#frontmatter-reference). If you then type an answer, everything after it runs on your own model. The same page lists cases where your model stays, such as model restrictions.

Having Kovnica enabled also adds about 750 tokens to every session. That is Claude Code's own estimate, which you can see with `claude plugin details kovnica`.

## What the test runs cost

These are single runs on one small sample app in December 2026, in US dollars at list prices. They show the order of size and are not a forecast. A larger repository or a longer interview will cost more.

| Step | Cost |
| --- | --- |
| Setup | $0.41 |
| Intent | $0.61 |
| Design | $1.16 |
| Build, first task | $1.02 |

The main conversation ran on Opus. It made up most of the cost.

In a second build, the main conversation ran on Sonnet. It completed every step, and that conversation cost $0.29 instead of $0.64. This compares one run of each on two different tasks, so treat it as a hint.

A trial of 0.4.0 on December 27, 2026 showed this limit. In a build of two tasks, the answer after the first task ended the Sonnet part, and Opus coordinated the second. That trial answered by typing. Whether picking an option keeps Sonnet has not been tested. The whole trial cost $5.49.

## Spend less

- Run `/model sonnet` before a build with several tasks, so that your answers do not move the work to a more expensive model. This [also becomes your default](https://code.claude.com/docs/en/model-config) for new sessions. To switch for one session only, run `/model` and press `s` on the row.
- [Check `availableModels`](setup.md#4-check-your-model-settings), so that the agents run on the models they ask for.
- Start a new session for each command. The state is in files, so nothing is lost.
- Name a token budget during the intent questions. It is recorded in the requirements. Kovnica does not measure your use or stop when you reach it.
