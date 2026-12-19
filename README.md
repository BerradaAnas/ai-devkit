# AI Dev Kit (working name)

A Claude Code plugin that sets up a project for AI-assisted development.
You run one command, answer a short interview, approve a plan, and Claude
builds the project's AI dev kit in the project folder.

**Version 0.1.0 (MVP).** The kit it builds:

- `CLAUDE.md`, or `AGENTS.md` shared with other AI tools
- `.claude/rules/` with path-scoped rules
- `.claude/skills/` for the project's repeated jobs
- hooks and permissions in `.claude/settings.json`
- `.mcp.json`, only when you ask for MCP servers

Its main rule: use what Claude Code already offers first (`/init`, `AGENTS.md`
support, `/import`, the skill-creator plugin, official plugins,
`/doctor prompt-audit`) and add only what those don't cover.

## Repository layout

```
.
├── .claude-plugin/
│   └── marketplace.json          # makes this repo a plugin marketplace
├── plugins/
│   └── ai-devkit/
│       ├── .claude-plugin/
│       │   └── plugin.json       # plugin manifest
│       └── skills/
│           └── setup/
│               ├── SKILL.md      # the skill: look, interview, plan, build, check
│               ├── interview.md  # question bank and answer-to-file mapping
│               ├── plan-template.md
│               ├── checklist.md  # final checks
│               └── templates/    # CLAUDE.md, AGENTS.md, rule, skill,
│                                 # settings.json, mcp.json, hook scripts
└── README.md
```

## Requirements

- Claude Code 2.1.283 or later (for `/doctor prompt-audit`; `AGENTS.md`
  support needs 2.1.277 or later)
- `jq` on your machine, for the hook scripts
- macOS, Linux, or Windows with Git Bash (the hook scripts are bash)

## Test it locally (before GitHub)

From the folder that holds this README:

1. Check the files:
   ```bash
   claude plugin validate .
   ```
2. Try it in a test project without installing anything:
   ```bash
   cd ~/sandbox/test-project
   claude --plugin-dir /path/to/this/repo/plugins/ai-devkit
   ```
   Then in the session:
   ```
   /ai-devkit:setup a small Node API for tracking expenses
   ```
3. Or install it from the local marketplace, the way users will:
   ```bash
   claude plugin marketplace add /path/to/this/repo
   claude plugin install ai-devkit@ai-devkit-marketplace
   ```
   After you edit a file, run `/reload-plugins` in the session.

### What to test

Run it on three projects and check each item:

| Test project | Check that it |
| --- | --- |
| Empty folder | asks what you're building first, and writes nothing before you approve |
| Small repo with no AI config | finds the real test and lint commands, runs `/init`, stays under the size budget |
| Repo that already has a CLAUDE.md | proposes additions only and never overwrites your file |

In each one, after the build: `/memory`, `/context`, `/hooks` and
`/permissions` show the new kit, and the hook scripts run.

## Install from GitHub

The repository is private for now, so only GitHub accounts with access to it
can install from it. On a machine where git can reach the repository:

```bash
claude plugin marketplace add BerradaAnas/ai-devkit
claude plugin install ai-devkit@ai-devkit-marketplace
```

or in a session: `/plugin marketplace add BerradaAnas/ai-devkit`.

Raise `version` in `plugin.json` for each release, so users get the update.
To share it with everyone, make the repository public on GitHub.

## Names

`ai-devkit` is a working name. To rename, change the plugin `name` in
`plugin.json`, the entry `name` in `marketplace.json` (keep the two the same),
and the folder under `plugins/`. Names can't start with `claude-` or
`anthropic-`.

## Roadmap

- **v0.1 (MVP):** this version.
- **v2:** improve what the MVP builds, using real test runs; update mode from
  `.claude/devkit-plan.md`; evals for the skill; optional stack packs such as
  Salesforce (Apex, LWC, `sf` CLI).
- **Later:** other AI tools such as Gemini, through `AGENTS.md`.
