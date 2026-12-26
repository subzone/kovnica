---
title: Troubleshooting
description: Common problems with Kovnica, their cause and what to do.
---

# Troubleshooting

## The install fails

Open the [repository](https://github.com/subzone/kovnica). If you see "404", it is private and you have no access. Otherwise check your version with `claude --version`. The one-line install needs 2.1.275 or later in a session, and 2.1.292 or later from the shell. For other messages, see [Troubleshoot plugins](https://code.claude.com/docs/en/plugins/troubleshooting).

## The commands don't appear

Run `/reload-plugins` or start a new session. Then look for Kovnica on the **Installed** tab in `/plugin`, and for a reason on the **Errors** tab.

## No board or wiki is found

Connect one, such as Atlassian for Jira and Confluence. Start a new session, check it with `/mcp`, and run `/kovnica:setup` again. Without a board, skip `/kovnica:tickets`.

## A step says that an earlier step comes first

The command found no matching [approval line](files.md#approval-lines) in `docs/kovnica/<name>/status.md`. Run the step it names. Also check that you are on a branch that has the file, and that you typed the work name exactly.

## Build stops because of uncommitted files

Commit or stash your own changes. Kovnica keeps only its own documents from earlier steps, so that your work doesn't end up in its pull request.

## Build picks no task, or the wrong one

A task counts as done when the pull request from its branch, `kovnica/<name>-<task ID>`, is merged. Work merged another way isn't recognized, so Kovnica asks you. You can always name the task: `/kovnica:build <name> T-2`.

## A command is blocked

Your permission mode, a rule or a hook refused it. Kovnica doesn't work around that. Allow the command, or run it yourself and tell Claude the result.

## The agents run on a more expensive model

Your settings probably have an `availableModels` list without Haiku, Sonnet or Opus. [Add them](setup.md#4-check-your-model-settings).

## Release finds no deployment workflow

Accept the task it offers, and build it with `/kovnica:build`. Kovnica doesn't deploy by hand.

## Verify says the gate stays closed

It can't tell which commit runs in the environment. Deploy with `/kovnica:release <name> qa` first, so that there is a record.

## Production is refused

The commit needs its own `Verified:` line, and that line must be in the default branch. Merge the records pull request. If a newer commit was merged since, verify that one.

## A run stopped halfway

Run the same command again with the same name. Finished documents stay in `docs/kovnica/`, and tickets that already have a key are updated.

## Something else

[Open an issue](https://github.com/subzone/kovnica/issues) with the command, the Kovnica and Claude Code versions, and what you expected. Leave out secrets and personal or confidential data. Report security problems [privately](safety.md#report-a-security-problem).
