# Kovnica

Kovnica is a plugin for Claude that will take a described intent from your board to production with a team of specialist agents. You approve the scope, the design, the merge and the release. The name is Serbian for a mint, the place where metal is struck into something you can use.

**Status:** early development. The path from an intent to production is written. Every step except the security test has run on a small sample app with pretend environments. It has not run on a real project or cloud account yet.

## What works today

| Command | What it does | Who decides |
| --- | --- | --- |
| `/kovnica:setup` | Checks which board, code host, CI and cloud tools you have, and proposes what is missing | You |
| `/kovnica:intent` | Asks clarifying questions one at a time, then writes the requirements | You approve the scope |
| `/kovnica:design` | Writes architecture decisions, a Well-Architected review and a delivery plan | You approve the design |
| `/kovnica:tickets` | Creates an epic, tickets and wiki pages on your board | You confirm before anything is created |
| `/kovnica:build` | Takes one task through code, tests and an independent review, then opens a pull request that also holds the documents of the earlier stages | You approve the push, and you merge |
| `/kovnica:release` | Deploys a version to dev or QA with your own pipeline, and prepares the production release | You approve each deployment, and you start production |
| `/kovnica:verify` | Checks QA with scans, manual testing, synthetic users and a scoped security test | You accept the result |

Each agent runs on the cheapest model expected to suit its job: Haiku for tickets, test runs and synthetic users, Sonnet for requirements, design, code, pipelines and tests, and Opus for architecture, code review and security. A developer moves up to Opus only after two failed fixes. If your settings limit the models with `availableModels`, include Haiku, Sonnet and Opus. Otherwise Claude Code runs the agents on another model, and the token savings are lost.

Your main conversation uses the model you choose, and it can cost more than the agents. In our first test, a build with the main conversation on Sonnet completed every step for less than half the main conversation's cost on Opus. That is one run of each on different tasks, so treat it as a starting point. Run `/model sonnet` before `/kovnica:build` to try it.

## Install

Once this repository is public and has a release, run this in Claude Code 2.1.275 or later:

`/plugin install kovnica --marketplace subzone/kovnica`

## What it runs, reads and sends

- It reads your repository and lists the tools available in your session.
- It writes documents under `docs/kovnica/` in your repository. `/kovnica:build` also changes code and tests on a new branch.
- `/kovnica:build` runs your project's own test, lint and build commands. After you approve, it pushes the branch and opens a pull request with your code host's tool, such as `gh`. It never merges.
- `/kovnica:release` starts your deployment workflow for dev or QA after you approve, and sends read-only requests to check the result. The skill tells Claude never to start or approve a production deployment. That is an instruction, not a lock: Claude Code works with your own code host sign-in. Add a deny rule for your production workflow to Claude Code's permissions, such as `Bash(gh workflow run deploy-production*)`, and protect the workflow on the code host.
- `/kovnica:release` and `/kovnica:verify` offer to save their records with a pull request.
- `/kovnica:verify` runs the scan commands your repository has, and sends requests to the test environment you name. It installs no scanner.
- The security test runs only with a scope file that you confirm. It sends single requests to the listed addresses, never to production. The agent sends them with shell commands, so run this test in a permission mode that asks before each command. It has no exploit code, guesses no passwords and sends no heavy traffic. It does not replace a penetration test by a qualified tester.
- Test output may go to a temporary file.
- `/kovnica:tickets` creates, links and updates tickets and pages, and moves the tickets of merged tasks to done, through the board and wiki tools you connected and after you confirm. It never deletes them.
- The architect, DevOps and security agents may search the web and read public pages, such as cloud prices and security advisories.
- It ships no hooks, no MCP servers and no executables, and it has no telemetry.

This section changes with every release that changes the behavior.

## Example prompts

- Set up Kovnica for this repository.
- `/kovnica:intent Let customers download their invoices as PDF`
- `/kovnica:design invoice-download`
- `/kovnica:build invoice-download T-1`
- `/kovnica:release invoice-download qa`
- `/kovnica:verify invoice-download`

## Support

Open an issue in this repository. Report security problems privately, as [SECURITY.md](SECURITY.md) describes.

## License

[MIT](LICENSE)
