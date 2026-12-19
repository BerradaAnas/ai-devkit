# ai-devkit

Sets up a project for AI-assisted development in Claude Code. Run
`/ai-devkit:setup [what the project is]` in your project folder. Claude looks
at the code, interviews you, shows a plan for a small dev kit (CLAUDE.md or
AGENTS.md, rules, skills, hooks and permissions, MCP servers only on request)
and builds it only after you approve. It uses Claude Code's own features first:
/init, AGENTS.md support, /import, the skill-creator plugin, official plugins
and /doctor prompt-audit. See the README at the repository root for install
and test steps.
