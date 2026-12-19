# Final check

Run these after the build. Fix problems before you report, with the
developer's OK for anything beyond the approved plan.

1. **JSON parses:** `jq . .claude/settings.json` and, if created, `jq . .mcp.json`.
   No hook `command` holds an absolute path: each starts with the
   CLAUDE_PROJECT_DIR variable, as in templates/settings.json.
2. **Hook scripts run:** for each script in `.claude/hooks/`:
   - it is executable (`chmod +x`),
   - it handles sample input, for example
     `echo '{"tool_name":"Edit","tool_input":{"file_path":"src/app.ts"}}' | .claude/hooks/format-on-edit.sh; echo "exit $?"`
   - a protect hook exits 2 for a protected path and 0 for a normal one.
3. **Instruction file:** under 120 lines, no invented commands, every
   `TODO:` listed in the report. If `AGENTS.md` is the shared file,
   `CLAUDE.md` starts with `@AGENTS.md`.
4. **Rules:** each file has valid `paths:` frontmatter or none at all.
5. **Skills:** each `SKILL.md` has `name` and `description` frontmatter on
   line 1, and side-effect skills have `disable-model-invocation: true`.
6. **No secrets** anywhere in the kit. `.env` reads are denied.
7. **Prompt audit:** run `/doctor prompt-audit` (Skill tool) and apply
   fixes the developer agrees to. Needs Claude Code 2.1.283 or later.
8. **Live check, for the developer:** start a new session, then
   `/memory` (instruction files loaded), `/context` (kit size),
   `/hooks` (hooks registered), `/permissions` (rules active).
