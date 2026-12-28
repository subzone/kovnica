# Changelog

## 0.4.2

- The plugin links to the documentation at its earlier address, subzone.github.io/kovnica, which opens the current site. The directory refused 0.4.1 because its live version does not have the new address. Skills and agents are the same as in 0.4.1.

## 0.4.1

- The directory's automatic check refused 0.4.0. Skills and agents now describe document formats in words instead of sample blocks, and name documents without their file ending. The documents, their names and the safety rules are the same.
- The temporary diff of a review is called `review-diff`.
- Build always says which tasks and agents it uses, and which it leaves out, before it starts. It ends with one next step.
- Design marks its decisions as accepted once you approve, and the plan follows a changed decision.

## 0.4.0

- New command `/kovnica:next`: it shows where the work stands and names the next step. It only reads, and you still type the commands that change something.
- Questions come as options you can pick, where Claude Code offers that. Approvals never have a recommended answer.
- Every command ends the same way: result, what is open, next step.
- Setup, design, tickets and build ask for Sonnet in the main conversation while they run. Intent, verify and release keep your model.
- `/kovnica:build` takes up to three tasks in one run, each with its own review, pull request and approval.
- Design changes always go back to the architect, and build says which tasks and agents it will use before it starts.
- Agents have colors by kind of work.
- The documentation moved to [kovnica.mymilenko.com](https://kovnica.mymilenko.com/). The old address redirects there.

## 0.3.7

- Plainer wording for manual approval and allowed models. The rules are the same.

## 0.3.6

- Plainer wording in the README, skills and agents, without shell commands and settings names, as the plugin directory asks. The steps and safety rules are the same.
- Installation steps are on the documentation site only.

## 0.3.5

- The plugin has its own `plugin/` folder, so an installation no longer includes the documentation site and the release checks. The skills and agents are unchanged.

## 0.3.4

- The documentation link opens the [documentation site](https://kovnica.mymilenko.com/).

## 0.3.3

- Documentation site in `docs/`. The skills and agents are unchanged.

## 0.3.2

- New listing icon, a coin stamped with a K and a cursor.

## 0.3.1

- Tickets are linked to the tickets they depend on, to their source and to their pages.
- Tickets and pages are checked against the files, and merged tasks move to done after approval.
- The epic and page addresses are kept with the work.
- Listing icon and links, a troubleshooting section and a fuller privacy statement.

## 0.3.0

- Verify skill, with scan triage, manual QA, synthetic users and scoped security testing.
- Release skill, through dev and QA to a production release that the user starts.
- DevOps engineer, security engineer, manual QA, synthetic user and penetration tester agents.
- Build takes pipeline and infrastructure tasks.

## 0.2.0

- Build skill, from one task to a reviewed pull request.
- UX designer, backend developer, frontend developer, QA automation, runner and code reviewer agents.

## 0.1.0

- Setup, intent, design and tickets skills.
- Product manager, architect and scrum master agents.
- Release checks and directory validation in CI.
