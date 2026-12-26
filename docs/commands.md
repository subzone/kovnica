---
title: Commands
description: Reference for the seven Kovnica commands, with inputs, results and stop conditions.
---

# Commands

| Command | Input | Claude may start it by itself |
| --- | --- | --- |
| [`/kovnica:setup`](#setup) | none | Yes |
| [`/kovnica:intent`](#intent) | what you want, or a ticket key | Yes |
| [`/kovnica:design`](#design) | work name | Yes |
| [`/kovnica:tickets`](#tickets) | work name | No |
| [`/kovnica:build`](#build) | work name, task ID (optional) | No |
| [`/kovnica:release`](#release) | work name, and `dev`, `qa` or `production` | No |
| [`/kovnica:verify`](#verify) | work name, environment (optional) | No |

For the first three, you can also ask in plain words, such as "Set up Kovnica for this repository". The other four change things outside your documents, so Claude [cannot start them on its own](https://code.claude.com/docs/en/skills). You type the command.

The **work name** is the folder name under `docs/kovnica/`, in lowercase with hyphens. `/kovnica:intent` chooses it.

## setup

Checks which board, wiki, code host, CI, browser and cloud tools you have. It asks about the gaps and shows a table with a suggestion for each missing need.

It does not install, connect or change anything. If a check is blocked, it says so.

## intent

Turns an intent or a ticket into approved requirements.

- **Reads:** the ticket, the README and the layout of the repository.
- **Writes:** `brief.md`, `prd.md`, and `status.md` after you approve.
- **Agent:** product manager.

It needs an answer, or an assumption you accept, for the problem, the result, what is out of scope, how to check it, data and rules, load and downtime, where it runs, and cost limits. A small fix may need one question or none.

## design

Turns the approved scope into decisions and a plan.

- **Needs:** an approved scope.
- **Writes:** `plan.md` and numbered files in `adr/`.
- **Agent:** architect.

Before you see the design, Kovnica checks that every acceptance criterion belongs to a task and that no task depends on itself.

## tickets

Copies the approved plan to your board and wiki.

- **Needs:** an approved design, and board and wiki tools in the session.
- **Creates or updates:** one epic, one ticket for each task, a page each for the requirements, the decisions and the plan, and the links between them.
- **Also offers:** to move the tickets of merged tasks to done.
- **Writes:** the ticket keys in `plan.md`, the addresses in `status.md`, and the project and space in `config.md`.
- **Agent:** scrum master.

You can run it again after the plan changes. Tickets that have a key in `plan.md` are updated, not created twice. Kovnica reads every ticket and page back and compares it with your files.

## build

Takes one task to a reviewed pull request.

- **Needs:** an approved design, and no uncommitted files of your own.
- **Branch:** `kovnica/<name>-<task ID>`, from the updated default branch.
- **Writes:** code and tests, a row in `log.md`, and `ui.md` if a screen is designed.

The team depends on the task:

| Task | Agents |
| --- | --- |
| Small fix or configuration | backend or frontend developer, runner, code reviewer |
| Backend feature | backend developer, QA automation, runner, code reviewer |
| Pipeline or infrastructure | DevOps engineer, runner, code reviewer |
| Screen or flow | UX designer, frontend developer, QA automation, runner, code reviewer |

**Task order.** Without a task ID, it takes the first open task whose dependencies are done. A task is done when its pull request is merged. A task in review is never picked.

**Limits on retries.** After two failed fixes of the same check, a new developer starts on Opus. After a third, Kovnica stops and asks you. The review goes through two rounds at most before what is left comes to you.

It never merges, approves, force-pushes or pushes to the default branch.

## release

Moves one version to one environment. A version is one commit on the default branch.

- **Needs:** a deployment workflow in the repository.
- **Asks for, the first time:** each environment's name, address, workflow and whether it is production.
- **Writes:** a row in `releases.md` for every deployment, failed ones included.
- **Agent:** runner, for the checks after a deployment.

**Dev and QA.** After your yes, Kovnica starts the workflow, follows it, and checks the health address and the main path. If something fails, it shows the way back and asks before it starts it.

**Production.** Kovnica stops unless `status.md` says that this exact commit was verified outside production, and that record is in the default branch. After your approval it gives you the link and the values to enter. You start the workflow.

Kovnica never deploys by hand when a workflow is missing. It offers a DevOps task instead.

## verify

Checks the version that runs in a test environment. It uses QA unless you name another environment, and never production.

| Check | Agents | When |
| --- | --- | --- |
| Scans of code, dependencies, secrets, images and infrastructure | runner, security engineer | Always |
| Manual QA | manual QA | Someone can notice the change |
| Synthetic users | synthetic user, three at most | A screen or public interface changed |
| [Security test](safety.md#security-test) | penetration tester | You ask for it, or the plan has a high threat that only a running system can show |

- **Needs:** an approved design. To open the gate, also a record of which commit runs there.
- **Writes:** `verification.md`, a `Verified:` line in `status.md` after you accept, and `test-scope.md` for a security test.

Kovnica installs no scanner. It uses scan results on your code host or the scan commands your repository has. A missing kind of scan is reported as not done.
