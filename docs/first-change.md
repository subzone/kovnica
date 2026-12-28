---
title: Your first change
description: Follow one small change from an idea to a verified release.
---

# Your first change

This page follows one small change from an idea to production. Start with something you could describe in a sentence, in a repository where a mistake is cheap.

The example adds a PDF download for invoices. The work name `invoice-download` is illustrative: Kovnica chooses a short name from your intent and tells you what it is.

## 1. Describe the intent

```text
/kovnica:intent Let customers download their invoices as PDF
```

You can also give a ticket key, if a board is connected:

```text
/kovnica:intent KEY-123
```

Kovnica reads your repository first, so it should not ask what the code already answers. Then it asks one question at a time, with a recommended answer where it can. It covers the problem, scope, acceptance checks, data, load, hosting and cost, and it skips what does not apply.

If you want to move on, say "go ahead". The open points are recorded as assumptions.

**You decide:** read the summary and `prd.md`, then approve the scope or ask for changes. Only a clear yes counts.

## 2. Approve a design

```text
/kovnica:design invoice-download
```

The architect writes one file for each decision that would be costly to reverse. It also writes a plan with a Well-Architected review, the threats, a cloud cost estimate and small tasks named `T-1`, `T-2` and so on.

**You decide:** look at the high risks, the cost and the order of the tasks. Then approve the design.

## 3. Create tickets, if you use a board

```text
/kovnica:tickets invoice-download
```

Kovnica asks for the project and space the first time. It shows everything it will create or change before it writes.

**You decide:** confirm the list. Kovnica never deletes tickets or pages, so removing them later is up to you.

## 4. Build the tasks

```text
/kovnica:build invoice-download
```

This takes the next open task. To choose one, add its ID, such as `T-2`. Before you start, commit or stash your own changes: Kovnica stops when it finds uncommitted files that are not its own.

A developer writes the code and unit tests, a QA agent adds tests for the acceptance criteria when the task needs them, and an independent reviewer reads the change. If the same check still fails after three fixes, Kovnica stops and shows you the options.

**You decide:** approve the push and the pull request. Then review and merge it on your code host. Kovnica never merges.

Repeat this for each task. Once the first pull request is merged, you can take up to three independent tasks in one run, such as `/kovnica:build invoice-download T-2 T-3`.

If you come back after a break, `/kovnica:next` shows where the work stands.

## 5. Deploy to QA

```text
/kovnica:release invoice-download qa
```

Kovnica finds your deployment workflow, checks that the pull requests are merged and their checks passed, and shows what will change. If you have no workflow, it offers to add a task that writes one, which `/kovnica:build` then takes.

**You decide:** approve the deployment. Kovnica starts the workflow, follows it, and checks the health address and the main path.

## 6. Verify QA

```text
/kovnica:verify invoice-download
```

This runs the scans your repository has, tries the feature the way a careful tester would, and can send synthetic users through it. Findings become new tasks if you agree. A critical or high finding blocks the gate until it is fixed, or until you accept it by its ID with a reason.

**You decide:** accept the result. Kovnica records the exact commit you accepted. A newer commit needs a new verification.

Save the records with the pull request it offers, and merge that too. The production step needs them in the default branch.

## 7. Release to production

```text
/kovnica:release invoice-download production
```

You see the whole release on one screen, including the way back.

**You decide:** approve the release, then start the production workflow yourself from the link. Tell Kovnica when it is running, and it follows the run and checks the result with read-only requests.
