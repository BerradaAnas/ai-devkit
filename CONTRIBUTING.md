# Contributing to urKit

Notes for working on the plugin itself. For using it, see the
[README](README.md).

## Repository layout

```
.
├── .claude-plugin/
│   └── marketplace.json          # makes this repo a plugin marketplace
├── plugins/
│   └── urkit/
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
├── docs/
│   └── hero.svg                  # README image
├── CLAUDE.md                     # instructions for Claude when working on this repo
├── CONTRIBUTING.md
├── tests/
│   └── test-hooks.sh             # checks the hook templates with sample input
└── README.md
```

## Test it locally

From the folder that holds this README:

1. Check the files and the hook templates:
   ```bash
   claude plugin validate .
   claude plugin validate plugins/urkit
   bash tests/test-hooks.sh
   ```
2. Try it in a test project without installing anything:
   ```bash
   cd ~/sandbox/test-project
   claude --plugin-dir /path/to/this/repo/plugins/urkit
   ```
   Then in the session:
   ```
   /urkit:setup a small Node API for tracking expenses
   ```
3. Or install it from the local marketplace, the way users will:
   ```bash
   claude plugin marketplace add /path/to/this/repo
   claude plugin install urkit@urkit-marketplace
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

## Releasing

Raise `version` in `plugins/urkit/.claude-plugin/plugin.json` for each
release, so users get the update.

## Renaming

The plugin is **urKit** (your kit: a dev kit for your project). Its id is
`urkit`, so the command is `/urkit:setup`, and the repository is
`BerradaAnas/urkit`.

To rename it again, change the plugin `name` in `plugin.json`, the entry
`name` in `marketplace.json` (keep the two the same), and the folder under
`plugins/`. Names can't start with `claude-` or `anthropic-`.

## Roadmap

- **v0.1 (MVP):** this version.
- **v2:** improve what the MVP builds, using real test runs; update mode from
  `.claude/urkit-plan.md`; evals for the skill; optional stack packs such as
  Salesforce (Apex, LWC, `sf` CLI).
- **Later:** other AI tools such as Gemini, through `AGENTS.md`.
