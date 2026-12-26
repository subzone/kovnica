---
title: Files it writes
description: Every document Kovnica keeps in your repository, and what the approval lines mean.
---

# Files it writes

Kovnica keeps its documents in your repository under `docs/kovnica/`. They hold the state of the work, so you can stop, start a new session and continue.

```text
docs/kovnica/
├── config.md              board, wiki and environments, shared by all work
└── <name>/
    ├── brief.md           your intent, the questions and your answers
    ├── prd.md             requirements and acceptance criteria
    ├── status.md          your approvals, and board and wiki addresses
    ├── adr/
    │   └── <number>-<short-name>.md
    ├── plan.md            review, threats, cost and tasks
    ├── ui.md              screens and states, if there are any
    ├── log.md             one row for each built task
    ├── releases.md        one row for each deployment
    ├── verification.md    findings and accepted risks
    └── test-scope.md      only for a security test
```

A file appears when its step first needs it. `/kovnica:build` adds the documents of the earlier steps to its pull request, so they are reviewed and stored with the code. During a review, Kovnica also writes `.review.diff` in the work folder. It deletes the file afterwards and never commits it.

## Approval lines

`status.md` is what the commands read before they continue:

| Line | Written after | Needed by |
| --- | --- | --- |
| `Scope: approved by <name>, <date>` | you approve the requirements | design |
| `Design: approved by <name>, <date>` | you approve the design | tickets, build, verify |
| `Verified: commit <full commit ID> in <environment>, accepted by <name>, <date>, conditions: <...>` | you accept a verification | a production release |
| `Release: commit <full commit ID> approved by <name>, <date>` | you approve a production release | your records |

These are lines of text in your repository. Anyone who can change the file can write one, so protect the default branch and review changes to it as you review code. Don't add a line by hand to skip a step.

## What the main documents contain

**prd.md** has the problem, users, scope, what is out of scope, acceptance criteria with IDs such as `AC-1`, quality needs for each Well-Architected pillar, the budget, and assumptions. A need nobody stated is written as "Not stated".

**Each file in `adr/`** has the context, the decision, the options with their arguments, and the consequences, including how to reverse it.

**plan.md** has the [Well-Architected review](well-architected.md), threats with their mitigation, the estimated cloud cost, the tasks, and the checks that only a person can do. Each task has an ID, a role, its dependencies, the criteria it covers and its ticket.

**log.md** has the date, agents and models, fix attempts, review rounds, tokens if the session shows them, and the pull request.

**releases.md** has the environment, commit, who started it, the result, the checks afterwards, accepted exceptions and the way back.

**verification.md** has each check with its result and what it did not cover, each finding with its severity and evidence, and the risks you accepted with your reason.
