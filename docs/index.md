---
title: Overview
description: What Kovnica does, how a change moves through it, and where you decide.
---

# Take an intent to production with a team of agents

Kovnica is a plugin for [Claude Code](https://code.claude.com/docs/en/overview). You describe what you want. Fourteen specialist agents write the requirements, design, code, tests and pipeline, and they check the result. You approve every stage that matters, and you start production yourself.

> **Early version.** Kovnica has run on one small sample app with pretend environments. It has not run on a real project or a real cloud account. [See what has been tested](tested.md) before you rely on it.

## The path of a change

Each step is a command. If you lose track, `/kovnica:next` shows where you are. Each command reads what the step before it wrote, and it stops at your decision.

<ol class="path">
  <li><code>/kovnica:setup</code><span>Finds the tools you have and proposes what is missing</span><span class="gate">You choose what to add</span></li>
  <li><code>/kovnica:intent</code><span>Asks questions one at a time, then writes the requirements</span><span class="gate">You approve the scope</span></li>
  <li><code>/kovnica:design</code><span>Writes the decisions, a Well-Architected review and the plan</span><span class="gate">You approve the design</span></li>
  <li><code>/kovnica:tickets</code><span>Copies the plan to your board and wiki. Optional</span><span class="gate">You confirm the list</span></li>
  <li><code>/kovnica:build</code><span>Takes a task through code, tests, review and a pull request</span><span class="gate">You approve the push, and you merge</span></li>
  <li><code>/kovnica:release</code><span>Deploys to dev or QA with your own pipeline</span><span class="gate">You approve each deployment</span></li>
  <li><code>/kovnica:verify</code><span>Tests the version that runs in QA</span><span class="gate">You accept the result</span></li>
  <li><code>/kovnica:release</code><span>Prepares production, then checks it afterwards</span><span class="gate">You approve, and you start it</span></li>
</ol>

## What you need

- Claude Code, and a Git repository to work in.
- A code host, for pull requests and deployments. Only GitHub, through its `gh` tool, has been tested.
- A deployment workflow, for releases. If you have none, Kovnica can plan and write one.
- A board and a wiki are optional. Only Jira and Confluence have been tested.

## Where to go next

- [Install and set up](setup.md) Kovnica in your repository.
- [Take your first change](first-change.md) from an idea to a verified release.
- [Read the safety page](safety.md) before you connect it to anything that matters. It says what is enforced and what is only an instruction.

The name is Serbian for a mint, the place where metal is struck into something you can use.
