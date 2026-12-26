---
title: Approvals and safety
description: What Kovnica runs, reads and sends, what is enforced, and how to lock production.
---

# Approvals and safety

Kovnica acts with your permissions: your files, your shell, your code host sign-in and your connected tools. This page separates what is technically blocked from what is only an instruction to Claude.

## What is enforced, and what is not

| Protection | How it works |
| --- | --- |
| Tickets, build, release and verify start only when you type the command | Enforced by Claude Code |
| Each agent's [list of tools](agents.md#what-each-agent-can-use) | Enforced by Claude Code |
| Your permission mode, and your allow and deny rules | Enforced by Claude Code, within the [limits it documents](https://code.claude.com/docs/en/permissions) |
| Waiting for your yes at each gate | Instruction |
| Never merging, force-pushing or pushing to the default branch | Instruction. Enforce it with branch protection |
| Never starting production | Instruction. [Enforce it yourself](#lock-production) |
| Ignoring orders hidden in tickets, pages and files | Instruction |
| The limits of the security test | Instruction |

An instruction is usually followed, but it is not a guarantee. Use the controls of your code host and cloud account for anything you could not undo.

## Lock production

Do both of these before you use `/kovnica:release`.

**1. Add a deny rule in Claude Code.** Put it in `.claude/settings.json` in the repository, or in `~/.claude/settings.json` for all your projects:

```json
{
  "permissions": {
    "deny": ["Bash(gh workflow run deploy-production*)"]
  }
}
```

Replace `deploy-production` with the name of your workflow file. A deny rule matches the text of a command, so the same action written another way can pass. Claude Code's documentation says that such a rule [isn't a security boundary](https://code.claude.com/docs/en/permissions). That is why you need the second step.

**2. Protect the workflow on your code host.** On GitHub, require a reviewer for the production environment. On the Free, Pro and Team plans, required reviewers are [available only for public repositories](https://docs.github.com/en/actions/reference/workflows-and-actions/deployments-and-environments). In a private repository on those plans, limit who can start the workflow and which branch it deploys from.

If the same person signs in, starts Claude Code and may approve production, a rule on the code host cannot tell the two apart. Give the approval to someone else where it matters.

## Permission modes

Kovnica works in any [permission mode](https://code.claude.com/docs/en/permission-modes) that lets the agents do their job. In Manual mode, Claude Code asks before most edits and commands, so a build needs you at the keyboard. In auto mode, a classifier reviews actions instead of you. The [test runs](tested.md) used auto mode.

The gates are questions in the conversation. They are separate from permission prompts, and Kovnica is told to ask them in every mode.

## Security test

The security test is optional and separate from the scans. **It has never been run**, so treat it as unproven.

It starts only after you confirm a scope file with:

- the exact addresses to test, none of them production
- who owns the system, and who authorized the test
- the first and last day
- what is off limits, and where the test accounts are

Test only systems that you own or have written permission to test.

Kovnica asks you to use a permission mode that asks before each command, because a hostile page could try to steer the agent. Use Manual mode for this. It cannot set or check the mode itself, and Claude Code still runs [some read-only commands](https://code.claude.com/docs/en/permission-modes) there without asking.

The agent looks at transport security, headers, cookies, sign-in, access between test accounts, error messages, input handling and known advisories. It is told never to run exploit code, guess passwords, send heavy traffic or change data it did not create. Claude or a tool may refuse a check, and Kovnica then reports it as not done.

This does not replace a penetration test by a qualified tester.

## What it runs

- Your project's own test, lint, build and scan commands.
- Git, on a new branch. After your approval, it pushes and opens a pull request with your code host's tool, such as `gh`.
- Your deployment workflow for dev or QA, after your approval.
- Requests to the test environment you name, and read-only requests to production after a release.

It ships no hooks, no MCP servers and no executables.

## What it reads and sends

- **Reads:** your repository, your answers, the tickets you name, and the tools available in your session. Each release also reads checks and review comments on your code host.
- **Your board and wiki** receive tickets and pages after you confirm. Kovnica never deletes them.
- **Your code host** receives branches, pull requests and workflow starts after you approve.
- **The web:** the architect, DevOps engineer and security engineer may search and read public pages. Their search words can describe your technology.
- **Claude** processes all of this under your own agreement with Anthropic.
- **The author of Kovnica** receives nothing. There is no telemetry.

Test output may stay in a temporary file on your computer. See the [privacy statement](https://github.com/subzone/kovnica/blob/release/PRIVACY.md).

## Report a security problem

Use **Security > Report a vulnerability** in the [repository](https://github.com/subzone/kovnica/security). Please don't open a public issue for it.
