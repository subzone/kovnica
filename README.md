# Kovnica

Kovnica is a plugin for Claude that will take a described intent from your board to production with a team of specialist agents. You approve the scope, the design, the merge and the release. The name is Serbian for a mint, the place where metal is struck into something you can use.

**Status:** early development. Version 0.1.0 contains only the setup skill.

## What works today

`/kovnica:setup` checks which board, code host, CI and cloud tools your project can already use. It then proposes what is missing from Claude's directory. It installs nothing.

## Install

Once this repository is public and has a release, run this in Claude Code 2.1.275 or later:

`/plugin install kovnica --marketplace subzone/kovnica`

## What it runs, reads and sends

- It reads your repository and lists the tools available in your session.
- It ships no hooks, no MCP servers and no executables.
- It sends no data anywhere and has no telemetry.

This section changes with every release that changes the behavior.

## Example prompts

- Set up Kovnica for this repository.
- What does Kovnica need before it can work with our Jira project?
- Which of our CI and cloud tools can Kovnica use?

## Support

Open an issue in this repository. Report security problems privately, as [SECURITY.md](SECURITY.md) describes.

## License

[MIT](LICENSE)
