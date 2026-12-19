# urKit

![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-d97757)
![version](https://img.shields.io/badge/version-0.1.0-blue)
![license](https://img.shields.io/badge/license-MIT-green)

Set up any project for Claude Code in one command. urKit looks at your code,
asks you a few questions, shows you a plan, and builds a small AI dev kit for
your project once you approve it.

<p align="center">
  <img src="docs/hero.svg" alt="Install the plugin, run /urkit:setup, approve the plan, and get CLAUDE.md, rules, skills and settings" width="880">
</p>

## Install

```bash
claude plugin marketplace add BerradaAnas/ai-devkit
claude plugin install urkit@urkit-marketplace
```

## Use

Open Claude Code in your project and run:

```
/urkit:setup a small Node API for tracking expenses
```

The description after the command is optional. Then:

1. **Look:** Claude reads your project: stack, real commands, existing AI config.
2. **Interview:** it asks only what it couldn't find out.
3. **Plan:** it shows every file it will create, every permission and hook.
4. **You approve:** nothing is written until you say yes.
5. **Build and check:** it writes the kit and checks that it works.

Run `/urkit:setup` again later to update the kit.

## What you get

- `CLAUDE.md`, or `AGENTS.md` shared with other AI tools
- `.claude/rules/` with rules for parts of your code
- `.claude/skills/` for jobs you repeat
- permissions and hooks in `.claude/settings.json`
- `.mcp.json`, only if you ask for MCP servers

It never overwrites your files, keeps the kit small, and uses Claude Code's
own features (`/init`, official plugins, `/doctor prompt-audit`) before
writing anything of its own.

## Requirements

- Claude Code 2.1.283 or later
- `jq`, for the hooks (`brew install jq`, `sudo apt install jq`, or
  `winget install jqlang.jq`)
- macOS, Linux, or Windows with Git Bash

## License

MIT. Working on urKit itself? See [CONTRIBUTING.md](CONTRIBUTING.md).
