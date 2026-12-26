# Kovnica

Kovnica is a plugin for Claude that will take a described intent from your board to production with a team of specialist agents. You approve the scope, the design, the merge and the release. The name is Serbian for a mint, the place where metal is struck into something you can use.

**Status:** early development. The path from an intent to a reviewed pull request is written. Deployment, security testing and synthetic users come next.

## What works today

| Command | What it does | Who decides |
| --- | --- | --- |
| `/kovnica:setup` | Checks which board, code host, CI and cloud tools you have, and proposes what is missing | You |
| `/kovnica:intent` | Asks clarifying questions one at a time, then writes the requirements | You approve the scope |
| `/kovnica:design` | Writes architecture decisions, a Well-Architected review and a delivery plan | You approve the design |
| `/kovnica:tickets` | Creates an epic, tickets and wiki pages on your board | You confirm before anything is created |
| `/kovnica:build` | Takes one task through code, tests and an independent review, then opens a pull request that also holds the documents of the earlier stages | You approve the push, and you merge |

Each agent runs on the cheapest model expected to suit its job: Haiku for tickets and test runs, Sonnet for requirements, design, code and tests, and Opus for architecture and code review. A developer moves up to Opus only after two failed fixes. If your settings limit the models with `availableModels`, include Haiku, Sonnet and Opus. Otherwise Claude Code runs the agents on another model, and the token savings are lost.

Your main conversation uses the model you choose, and it can cost more than the agents. In our first test, a build with the main conversation on Sonnet completed every step for less than half the main conversation's cost on Opus. That is one run of each on different tasks, so treat it as a starting point. Run `/model sonnet` before `/kovnica:build` to try it.

## Install

Once this repository is public and has a release, run this in Claude Code 2.1.275 or later:

`/plugin install kovnica --marketplace subzone/kovnica`

## What it runs, reads and sends

- It reads your repository and lists the tools available in your session.
- It writes documents under `docs/kovnica/` in your repository. `/kovnica:build` also changes code and tests on a new branch.
- `/kovnica:build` runs your project's own test, lint and build commands. After you approve, it pushes the branch and opens a pull request with your code host's tool, such as `gh`. It never merges.
- Test output may go to a temporary file.
- `/kovnica:tickets` creates and updates tickets and pages through the board and wiki tools you connected, after you confirm. It never deletes them.
- The architect agent may search the web and read public documentation, such as cloud prices.
- It ships no hooks, no MCP servers and no executables, and it has no telemetry.

This section changes with every release that changes the behavior.

## Example prompts

- Set up Kovnica for this repository.
- `/kovnica:intent Let customers download their invoices as PDF`
- `/kovnica:design invoice-download`
- `/kovnica:build invoice-download T-1`

## Support

Open an issue in this repository. Report security problems privately, as [SECURITY.md](SECURITY.md) describes.

## License

[MIT](LICENSE)
