# Contributing and releasing

Work happens on `main`. The `release` branch holds only what users get, and the Claude directory follows it.

## Release

1. On `main`, raise `version` in `.claude-plugin/plugin.json` and add the same version to `CHANGELOG.md`.
2. If the plugin runs, reads or sends anything new, update that section of `README.md` in the same change.
3. Open a pull request from `main` to `release`. The checks must pass.
4. Merge it. The directory scans the new commit and publishes it according to the listing's settings.

Never push directly to `release`. To undo a release, revert it on `main` and ship the result as a new, higher version.

## Rules the checks enforce

- No `bin/` folder, archives, compiled files, symbolic links, submodules or Git LFS.
- No package launchers or package installs inside the plugin.
- Non-image files stay under 256 KiB, and the plugin stays under 512 files.

## Documentation site

The site is built by GitHub Pages from the `docs/` folder with Jekyll. Each page is a Markdown file, and `docs/_data/nav.yml` holds the menu.

- Update the pages in the same change that alters a skill or an agent.
- State only what the skills, the agents or official documentation say. `docs/tested.md` lists what has and has not run.
- In the Pages settings, publish the `release` branch and the `/docs` folder, so that the site matches the released version.
