# Kovnica

Kovnica is a plugin for Claude Code that takes a described intent from your board to production with a team of specialist agents. You approve the scope, the design, the merge and the release. The name is Serbian for a mint, the place where metal is struck into something you can use.

**Status:** early version. Every step except the security test has run on a small sample app with pretend environments, some of them only in an earlier version. It has not run on a real project or cloud account yet.

## What works today

| Command | What it does | Who decides |
| --- | --- | --- |
| `/kovnica:next` | Shows where the work stands and names the next step | You |
| `/kovnica:setup` | Checks which board, code host, CI and cloud tools you have, and proposes what is missing | You |
| `/kovnica:intent` | Asks clarifying questions one at a time, then writes the requirements | You approve the scope |
| `/kovnica:design` | Writes architecture decisions, a Well-Architected review and a delivery plan | You approve the design |
| `/kovnica:tickets` | Creates an epic, tickets and wiki pages on your board | You confirm before anything is created |
| `/kovnica:build` | Takes one task, or up to three one after another, through code, tests and an independent review. Each gets its own pull request, and the first also holds the documents of the earlier stages | You approve the push, and you merge |
| `/kovnica:release` | Deploys a version to dev or QA with your own pipeline, and prepares the production release | You approve each deployment, and you start production |
| `/kovnica:verify` | Checks QA with scans, manual testing, synthetic users and a scoped security test | You accept the result |

Each agent runs on the cheapest model expected to suit its job: Haiku for tickets, test runs and synthetic users, Sonnet for requirements, design, code, pipelines and tests, and Opus for architecture, code review and security. A developer moves up to Opus only after two failed fixes. If only certain models are allowed on your computer, include Haiku, Sonnet and Opus. Otherwise the agents run on another model, and the token savings are lost.

Kovnica is tested in Claude Code only. Its agents do most of the work, and not every Claude app loads a plugin's agents.

Your main conversation can cost more than the agents. The setup, design, tickets and build commands therefore ask for Sonnet there when you type them. The other commands keep the model you chose, because they rest on judgment. Sonnet applies until Claude ends its turn. If you then type an answer, the rest runs on your own model again. To stay on Sonnet, choose it for the whole session. In our first test, a build with the main conversation on Sonnet completed every step for less than half the main conversation's cost on Opus. That is one run of each on different tasks, so treat it as a starting point.

## Documentation

The [documentation site](https://subzone.github.io/kovnica/) covers installation and setup, a first change, every command and agent, safety and what has been tested.

## What it runs, reads and sends

- It reads your repository and lists the tools available in your session.
- Most commands hand work to the plugin's own agents. They run in your session, with your access.
- `/kovnica:next` only reads: the documents, and the state of the pull requests on your code host.
- It writes documents under `docs/kovnica/` in your repository. `/kovnica:build` also changes code and tests on a new branch.
- `/kovnica:build` runs your project's own test, lint and build commands. After you approve, it pushes the branch and opens a pull request with your code host's own tool and your sign-in there. It never merges.
- `/kovnica:release` starts your deployment workflow for dev or QA after you approve, and sends read-only requests to check the result. The skill tells Claude never to start or approve a production deployment. That is an instruction, not a lock: Claude works with your own code host sign-in. Block your production workflow on your computer and protect it on the code host, as the [safety page](https://subzone.github.io/kovnica/safety.html#lock-production) shows.
- `/kovnica:release` and `/kovnica:verify` offer to save their records with a pull request.
- `/kovnica:verify` runs the scan commands your repository has, and sends requests to the test environment you name. It adds no scanner.
- The security test runs only with a scope file that you confirm. It sends single requests to the listed addresses, never to production. The agent sends them from your computer, so use manual approval during this test. Some read-only commands can still run without asking. It has no exploit code, does not guess sign-in details and sends no heavy traffic. It does not replace a penetration test by a qualified tester.
- Test output may go to a temporary file.
- `/kovnica:tickets` creates, links and updates tickets and pages, and moves the tickets of merged tasks to done, through the board and wiki tools you connected and after you confirm. It never deletes them.
- The architect, DevOps and security agents may search the web and read public pages, such as cloud prices and security advisories.
- The plugin consists of written instructions for Claude. It contains no program code and no connection of its own to any service, and it has no telemetry.

This section changes with every release that changes the behavior.

## Example prompts

- Set up Kovnica for this repository.
- `/kovnica:next`
- `/kovnica:intent Let customers download their invoices as PDF`
- `/kovnica:design invoice-download`
- `/kovnica:build invoice-download T-1`
- `/kovnica:build invoice-download T-2 T-3`
- `/kovnica:release invoice-download qa`
- `/kovnica:verify invoice-download`

## Troubleshooting

- **The agents run on a more expensive model than described.** Haiku, Sonnet and Opus are probably not all allowed on your computer. The [setup page](https://subzone.github.io/kovnica/setup.html) shows how to allow them.
- **No board or wiki is found.** Connect one, such as Atlassian for Jira and Confluence, then start a new session and run `/kovnica:setup`. Without a board, skip `/kovnica:tickets`. The other steps work from the files in `docs/kovnica/`.
- **A command is blocked.** Claude or a rule on your computer refused it. Kovnica does not work around that. Allow the command yourself, or run it and tell Claude the result.
- **A step says that an earlier step comes first.** It reads the approvals in the status document in `docs/kovnica/<name>/`. Run the step it names.
- **You lost track.** Run `/kovnica:next`.
- **A run stopped halfway.** Start the same command again with the same name. Finished documents stay in `docs/kovnica/`, and tickets that already have a key are updated, not created twice.

## Privacy

Kovnica collects nothing and sends nothing to its author. The [privacy statement](https://github.com/subzone/kovnica/blob/release/PRIVACY.md) says which services your own data can reach, and where it stays.

## Support

[Open an issue](https://github.com/subzone/kovnica/issues). Report security problems privately, as the [security policy](https://github.com/subzone/kovnica/blob/release/SECURITY.md) describes.

## License

[MIT](LICENSE)
