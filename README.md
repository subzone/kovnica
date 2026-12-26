# Kovnica

Kovnica is a plugin for Claude Code that takes a described intent from your board to production with a team of specialist agents. You approve the scope, the design, the merge and the release.

- **Use it:** the [documentation](https://subzone.github.io/kovnica/) covers setup, a first change, every command and what has been tested.
- **Know what it does:** the [plugin's README](plugin/README.md) lists what it runs, reads and sends.
- **Get help:** [open an issue](https://github.com/subzone/kovnica/issues). Report security problems as [SECURITY.md](SECURITY.md) describes.

## Install

Run this in Claude Code 2.1.275 or later:

`/plugin install kovnica --marketplace subzone/kovnica`

## In this repository

| Folder | Content |
| --- | --- |
| `plugin/` | The plugin, which is all that users install |
| `docs/` | The documentation site |
| `.claude-plugin/` | The marketplace file that points to the released plugin |

[CONTRIBUTING.md](CONTRIBUTING.md) explains how changes are made and released. The license is [MIT](LICENSE).
