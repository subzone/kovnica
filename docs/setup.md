---
title: Install and set up
description: Install Kovnica in Claude Code, connect your tools and check your settings.
---

# Install and set up

> **Availability.** These commands need access to the [Kovnica repository](https://github.com/subzone/kovnica). If that page shows "404", the repository is still private and the install will fail. As of December 2026, Kovnica is not in Anthropic's plugin directory.

## 1. Install the plugin

In a Claude Code session, version 2.1.275 or later:

```text
/plugin install kovnica --marketplace subzone/kovnica
```

Or from your shell, with Claude Code 2.1.292 or later:

```bash
claude plugin install kovnica --marketplace subzone/kovnica
```

Both add the marketplace `kovnica-marketplace` and install the released version. A plugin installed from the shell loads in your next session, or after `/reload-plugins` in an open one. For other scopes and apps, see [Install and manage plugins](https://code.claude.com/docs/en/discover-plugins).

To confirm it, type `/kovnica` in a session. The seven commands should appear.

### Try it without installing

Clone the repository and load it for one session:

```bash
git clone https://github.com/subzone/kovnica.git
claude --plugin-dir ./kovnica
```

This runs the `main` branch, which can be ahead of the released version.

## 2. Connect a board and a wiki (optional)

Kovnica ships no connectors. It uses the tools that your Claude Code session already has.

For Jira and Confluence, add Atlassian on the [connectors page of claude.ai](https://claude.ai/customize/connectors) and sign in there. Connectors you add on claude.ai are [available in Claude Code](https://code.claude.com/docs/en/mcp#use-mcp-servers-from-claude-ai) when you are logged in with the same account. Run `/mcp` to see them.

Without a board, skip `/kovnica:tickets`. Every other step works from files in your repository.

## 3. Sign in to your code host

`/kovnica:build` and `/kovnica:release` use your own sign-in. For GitHub, check it in your shell:

```bash
gh auth status
```

## 4. Check your model settings

The agents ask for Haiku, Sonnet and Opus. If your settings have an `availableModels` list, all three must be on it:

```json
{
  "availableModels": ["haiku", "sonnet", "opus"]
}
```

Without them, Claude Code [runs the agent on another model](https://code.claude.com/docs/en/sub-agents#when-an-allowlist-blocks-a-subagent-model), usually the one your main conversation uses, and you can lose the savings. If you have no such list, change nothing.

## 5. Block production in your permissions

Kovnica is told never to start a production deployment. That is an instruction, not a lock. [Add a deny rule and protect the workflow](safety.md#lock-production) before you use `/kovnica:release`.

## 6. Run setup in your repository

Open Claude Code in the repository and run:

```text
/kovnica:setup
```

It looks at the tools in your session, the Git remote, the CI configuration and the infrastructure code. It asks only about what it could not find. Then it shows a table of what you have, what is missing, and which plugin or connector fits. It installs and connects nothing.

Next: [your first change](first-change.md).

## Update

Auto-update is off by default for marketplaces like this one. Update from your shell:

```bash
claude plugin marketplace update kovnica-marketplace
claude plugin update kovnica@kovnica-marketplace
```

Then run `/reload-plugins` or start a new session. The [changelog](https://github.com/subzone/kovnica/blob/release/CHANGELOG.md) lists what changed.

## Remove

```bash
claude plugin uninstall kovnica@kovnica-marketplace
```

The documents in `docs/kovnica/` and your tickets, pages and pull requests stay where they are.
