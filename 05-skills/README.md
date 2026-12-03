# Skill Catalogue

Skills capture engineering expertise as reusable, version-controlled capabilities that teams use instead of reinventing prompts. They follow the [Agent Skills](https://agentskills.io/) format: a folder with a `SKILL.md` (YAML front matter + instructions) and optional supporting files.

## Layout

```text
<skill-name>/
├── SKILL.md              # front matter (name, description) + instructions
├── references/           # standards and knowledge the skill relies on
├── examples/             # correct and incorrect reference implementations
└── evaluations/
    └── test-cases.md     # cases used to evaluate the skill before release
```

## Catalogue

| Skill | Consumer | Priority | Status | Version |
|---|---|---|---|---|
| [requirement-analysis](requirement-analysis/SKILL.md) | BA | P0 | Draft | 0.1.0 |
| [acceptance-criteria-generation](acceptance-criteria-generation/SKILL.md) | BA / QA | P0 | Draft | 0.1.0 |
| [repository-onboarding](repository-onboarding/SKILL.md) | Architect | P0 | Draft | 0.1.0 |
| [feature-impact-analysis](feature-impact-analysis/SKILL.md) | Architect | P0 | Draft | 0.1.0 |
| [technical-design-generation](technical-design-generation/SKILL.md) | Architect | P0 | Draft | 0.1.0 |
| [dotnet-api-development](dotnet-api-development/SKILL.md) | Developer | P0 | Draft | 0.1.0 |
| [code-review](code-review/SKILL.md) | Developer | P0 | Draft | 0.1.0 |
| [unit-test-generation](unit-test-generation/SKILL.md) | Developer | P0 | Draft | 0.1.0 |
| [bug-root-cause-analysis](bug-root-cause-analysis/SKILL.md) | Developer | P0 | Draft | 0.1.0 |
| [test-scenario-generation](test-scenario-generation/SKILL.md) | QA | P0 | Draft | 0.1.0 |
| angular-component-development | Developer | P1 | Backlog | — |
| sql-performance-review | Developer | P1 | Backlog | — |
| security-review | Architect | P1 | Backlog | — |
| playwright-test-generation | QA | P1 | Backlog | — |
| legacy-dotnet-modernization | Architect / Developer | P1 | Backlog | — |

## Status definitions

- **Backlog** — identified, not started.
- **Draft** — authored, not yet evaluated.
- **Published** — evaluation cases pass; included in a release.
- **Deprecated** — replaced or retired.

## Installation in projects

`tools/ai-enablement.ps1 init` copies skills to tool discovery locations (validate per tool in [approved-tools.md](../01-governance/approved-tools.md)):

| Tool | Location |
|---|---|
| Claude Code | `.claude/skills/<skill-name>/` |
| GitHub Copilot | `.github/skills/<skill-name>/` (TODO: verify for chosen Copilot mode) |
| Codex | `.agents/skills/<skill-name>/` (scanned from the working directory up to the repo root; verified against Codex docs 2026-12-03) |

See [CONTRIBUTING.md](../CONTRIBUTING.md) for the skill development lifecycle.
