# Contributing and releasing

Work happens on `main`. The Claude directory and Kovnica's own marketplace follow the `release` branch.

Users get only the `plugin/` folder. The directory accepts nothing but Markdown, JSON, YAML, text and images there, so scripts, workflows and the documentation site stay outside it.

## Release

1. On `main`, raise `version` in `plugin/.claude-plugin/plugin.json` and add the same version to `CHANGELOG.md`.
2. If the plugin runs, reads or sends anything new, update that section of `plugin/README.md` in the same change.
3. Open a pull request from `main` to `release`. The checks must pass.
4. Merge it. The directory scans the new commit and publishes it according to the listing's settings.

Never push directly to `release`. To undo a release, revert it on `main` and ship the result as a new, higher version.

## Rules the checks enforce

- The plugin folder holds only Markdown, JSON, PNG images and the license, 500 KiB of text at most. It has no `bin/` folder, symbolic links or submodules.
- No package launchers, download-and-run commands, shebang lines or environment variables in the plugin's text.
- No words that the directory's text check flags, such as install steps, shell commands, and names of settings files or Claude Code options. The release script holds the list. Describe the step in plain words, and put exact commands on the documentation site. Never drop a safety rule to pass this check.
- In skills and agents, no web addresses, no code blocks, no variables, and nothing with a dot inside a word, such as a file name with its ending. Any of these can make the directory refuse an update: 0.4.0 was refused, most likely because it reads such file names as web addresses. Name a document without its ending, and describe formats in words.
- No web address or dotted name that the live directory version lacks. The directory refused 0.4.1 for the new documentation address. The release script compares the plugin with the commit in its `live` variable. Set that to the released commit each time the directory accepts a version. A new address needs an appeal.
- No file is over 256 KiB.

## Documentation site

The site is built by GitHub Pages from the `docs/` folder with Jekyll. Each page is a Markdown file, and `docs/_data/nav.yml` holds the menu.

- Update the pages in the same change that alters a skill or an agent.
- State only what the skills, the agents or official documentation say. `docs/tested.md` lists what has and has not run.
- In the Pages settings, publish the `release` branch and the `/docs` folder, so that the site matches the released version.
- `docs/CNAME` holds the site's domain. Without it, the site falls back to the github.io address. The plugin itself links to the github.io address, which redirects to the domain, because the directory does not accept a new address in an update.
