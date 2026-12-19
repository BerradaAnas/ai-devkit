# AI dev kit plan: <project name>

Date: <YYYY-MM-DD> · Made with AI Dev Kit 0.1.0

## The project in one line
<what it is, stack, stage>

## Files

| File | Action | Comes from | Why |
| --- | --- | --- | --- |
| CLAUDE.md | create | /init, then edited | project summary, commands, conventions |
| .claude/rules/testing.md | create | AI Dev Kit | test conventions, loads only for test files |
| .claude/skills/<name>/SKILL.md | create | skill-creator or AI Dev Kit | <repeated job> |
| .claude/settings.json | create or merge | AI Dev Kit | permissions and hooks below |
| .claude/hooks/<hook-name>.sh | create | AI Dev Kit | <what it does> |
| .gitignore | add 2 lines | AI Dev Kit | keep personal files out of git |

## Permissions

```json
{ "allow": [...], "ask": [...], "deny": [...] }
```

## Hooks

For each hook: event, matcher, what it does, and the full hook script.

## Recommended, for you to run

- `<install command>`: <why>

## Left out on purpose
- <item>: <one-line reason>

## Open TODOs
- <item>

---
Approve, change something, or cancel?
