# Kovnica

Kovnica is a plugin for Claude that will take a described intent from your board to production with a team of specialist agents. You approve the scope, the design, the merge and the release. The name is Serbian for a mint, the place where metal is struck into something you can use.

**Status:** early development. The first two gates work, from an intent to tickets. Building, testing and deploying come next.

## What works today

| Command | What it does | Who decides |
| --- | --- | --- |
| `/kovnica:setup` | Checks which board, code host, CI and cloud tools you have, and proposes what is missing | You |
| `/kovnica:intent` | Asks clarifying questions one at a time, then writes the requirements | You approve the scope |
| `/kovnica:design` | Writes architecture decisions, a Well-Architected review and a delivery plan | You approve the design |
| `/kovnica:tickets` | Creates an epic, tickets and wiki pages on your board | You confirm before anything is created |

Each agent runs on the cheapest model expected to suit its job: Haiku for tickets, Sonnet for requirements and Opus for architecture.

## Install

Once this repository is public and has a release, run this in Claude Code 2.1.275 or later:

`/plugin install kovnica --marketplace subzone/kovnica`

## What it runs, reads and sends

- It reads your repository and lists the tools available in your session.
- It writes documents under `docs/kovnica/` in your repository, and nowhere else on disk.
- `/kovnica:tickets` creates and updates tickets and pages through the board and wiki tools you connected, after you confirm. It never deletes them.
- The architect agent may search the web and read public documentation, such as cloud prices.
- It ships no hooks, no MCP servers and no executables, and it has no telemetry.

This section changes with every release that changes the behavior.

## Example prompts

- Set up Kovnica for this repository.
- `/kovnica:intent Let customers download their invoices as PDF`
- `/kovnica:design invoice-download`

## Support

Open an issue in this repository. Report security problems privately, as [SECURITY.md](SECURITY.md) describes.

## License

[MIT](LICENSE)
