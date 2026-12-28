---
title: What has been tested
description: What has run, on what, and what is still unproven in Kovnica.
---

# What has been tested

This page describes Kovnica 0.4.2, as of December 28, 2026. Most runs used versions up to 0.3.1. A trial of 0.4.0 on December 27 covered next, setup, intent, design and build, and a try of tickets without a board. A shorter trial of 0.4.1 on December 28 ran intent, design, next and build once each. Version 0.4.2 only changes links. Both trials found faults, and most of the corrections have not been run again.

All runs used one small sample app on one Mac, in Claude Code, in auto mode. Another Claude session gave the answers and approvals of a test user. Most steps ran once or a few times. No independent user has tried Kovnica yet.

## Has run

| Step | What ran |
| --- | --- |
| Setup, intent, design | One request, from questions to an approved plan. Starting from a Jira ticket was tried up to the first question |
| Build | Tasks through code, tests, review and a pull request on GitHub, including a pipeline that Kovnica wrote |
| Next | Named the right step at five stages, changed no file and refused to start a build. Without a code host it stopped and called the state unknown |
| Wording of 0.4.1 | Intent, design and build wrote their documents with the right names, headings, columns and approval lines, up to a local commit |
| Several tasks | Two tasks in one build, each with its own branch and approval, without a code host |
| Tickets | A real Jira project and Confluence space: one epic, seven tickets, three pages. A second run made no duplicates, and a changed task reached its ticket and page |
| Release | Dev, QA and production in pretend environments on the same Mac |
| Verify | Scans, manual QA and a fix. It rated a crash as high and blocked the release until the fix was verified |

The runs also found faults in Kovnica. For example, its first pipeline ran no tests or scans before a merge, and an agent rewrote text that it should have copied. The instructions were changed for these. Several of those changes have not been run again.

## Has not run

- The wording of 0.4.1 in setup, tickets, verify and release, and when build opens a pull request
- The corrections made after the 0.4.1 trial: the start message of build, which that trial left out, one next step at the end of build, a plan that follows a changed decision, and decisions marked as accepted
- No release for work without a deployment
- Questions as options to pick, and agent colors
- Release and verify since 0.4.0, and `/kovnica:next` or several tasks with a real code host
- The [security test](safety.md#security-test)
- A deployment to a real cloud account
- Recovery after a failed test, including the move to Opus
- The plainer wording since 0.3.6, which replaces exact Git commands with descriptions
- The newest changes to tickets: pages before tickets, and finished tasks that have no pull request
- Any board other than Jira, or any wiki other than Confluence
- Any code host or CI other than GitHub and GitHub Actions
- Claude apps other than Claude Code. Not every app loads a plugin's agents
- A large repository, or several people working at the same time

## What the automated checks cover

Every pull request runs Anthropic's plugin validator with its directory rules, and Kovnica's own release rules. These check the form of the plugin. They do not check how well the agents work.
