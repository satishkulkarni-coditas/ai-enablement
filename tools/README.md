# Tools

## ai-enablement.ps1

Project onboarding and synchronization script (Windows PowerShell 5.1+ or PowerShell 7). It copies approved assets, configures tool-specific instruction files and reports missing context. It **never overwrites** project-specific files.

```powershell
# Onboard a project (copies templates, context pack skeleton, standards and skills)
.\tools\ai-enablement.ps1 init -Target C:\src\my-project -Stack dotnet-angular

# Refresh shared assets (standards, skills) to this repository's version
.\tools\ai-enablement.ps1 update -Target C:\src\my-project -Version 0.1.0

# Report missing or unfilled context
.\tools\ai-enablement.ps1 validate -Target C:\src\my-project
```

| Command | Writes | Never touches |
|---|---|---|
| `init` | `AGENTS.md`, `CLAUDE.md`, `.github/copilot-instructions.md`, `.github/pull_request_template.md`, `docs/engineering/*` (only if missing); `.ai-enablement/` (standards, version); skills under `.claude/skills/` (Claude Code), `.github/skills/` (Copilot) and `.agents/skills/` (Codex) | Existing project files |
| `update` | `.ai-enablement/standards/`, shared skills, `.ai-enablement/version` | `AGENTS.md`, `docs/engineering/*`, project-specific skills |
| `validate` | Nothing | — |

`update` checks that `-Version` matches this repository's [VERSION](../VERSION); check out the matching tag first. Review the resulting changes in the project through a pull request.

A CLI can replace this script later if the need arises.

## repository-onboarding-prompt.md

The analysis prompt for tools that do not support skills. Same content as the `repository-onboarding` skill.
