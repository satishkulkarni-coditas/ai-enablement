# AI Engineering Enablement

Central, versioned source of shared AI engineering assets: governance, engineering standards, SDLC workflows, templates, reusable skills, quality gates, training and evaluations.

Delivery teams **consume** versioned releases of this repository and **contribute** improvements back through reviewed pull requests. Project-specific context stays in each project repository.

> Reference technologies: .NET, Angular, SQL Server.
> Source guide: *AI Engineering Enablement — A Practical Execution Guide for a Practice Lead* (v1.0).

## Repository map

| Folder | Purpose | Owner |
|---|---|---|
| [01-governance](01-governance/) | AI usage policy, approved tools, data security, agent permissions | Practice Lead + Information Security |
| [02-engineering-standards](02-engineering-standards/) | .NET, Angular, database, security and testing standards | Practice Lead + Senior Engineers |
| [03-development-workflows](03-development-workflows/) | Full, feature, fast-track bug and legacy modernization workflows | Practice Lead + Architect + BA Lead + QA Lead |
| [04-templates](04-templates/) | Agent instruction files, project context pack, spec and design templates | AI Enablement Architect |
| [05-skills](05-skills/) | Versioned, evaluated agent skills | Senior Engineers + AI Champions |
| [06-reference-projects](06-reference-projects/) | Working end-to-end reference implementations | Senior .NET / Angular Developers |
| [07-training](07-training/) | Role-based learning paths, learning program, guild playbook | Practice Lead + AI Champions |
| [08-evaluations](08-evaluations/) | Benchmark tasks, evaluation results, adoption metrics and ROI | Practice Lead + Engineering Managers |
| [09-quality-gates](09-quality-gates/) | Definition of done, enforcement rules, pipeline templates, architecture tests | QA Lead + DevOps + Technical Leads |
| [tools](tools/) | Project onboarding and synchronization script, onboarding prompt | DevOps + AI Enablement Architect |

## Getting started (project teams)

1. Read the [AI usage policy](01-governance/ai-usage-policy.md) and use only [approved tools](01-governance/approved-tools.md).
2. Onboard your repository:
   ```powershell
   .\tools\ai-enablement.ps1 init -Target C:\src\my-project -Stack dotnet-angular
   ```
3. Run the [repository onboarding prompt](tools/repository-onboarding-prompt.md) (or the `repository-onboarding` skill) to draft `docs/engineering/`.
4. Have the architect and technical lead review the generated context before committing.
5. Validate:
   ```powershell
   .\tools\ai-enablement.ps1 validate -Target C:\src\my-project
   ```
6. Pick the right [workflow](03-development-workflows/README.md) for each change.

## Skill catalogue

| Skill | Consumer | Priority | Status |
|---|---|---|---|
| [requirement-analysis](05-skills/requirement-analysis/SKILL.md) | BA | P0 | Draft |
| [acceptance-criteria-generation](05-skills/acceptance-criteria-generation/SKILL.md) | BA / QA | P0 | Draft |
| [repository-onboarding](05-skills/repository-onboarding/SKILL.md) | Architect | P0 | Draft |
| [feature-impact-analysis](05-skills/feature-impact-analysis/SKILL.md) | Architect | P0 | Draft |
| [technical-design-generation](05-skills/technical-design-generation/SKILL.md) | Architect | P0 | Draft |
| [dotnet-api-development](05-skills/dotnet-api-development/SKILL.md) | Developer | P0 | Draft |
| [code-review](05-skills/code-review/SKILL.md) | Developer | P0 | Draft |
| [unit-test-generation](05-skills/unit-test-generation/SKILL.md) | Developer | P0 | Draft |
| [bug-root-cause-analysis](05-skills/bug-root-cause-analysis/SKILL.md) | Developer | P0 | Draft |
| [test-scenario-generation](05-skills/test-scenario-generation/SKILL.md) | QA | P0 | Draft |

P1 backlog is tracked in [05-skills/README.md](05-skills/README.md). A skill moves from **Draft** to **Published** only after its evaluation cases pass (see [CONTRIBUTING.md](CONTRIBUTING.md)).

## Versioning

- The current release is in [VERSION](VERSION); changes are recorded in [CHANGELOG.md](CHANGELOG.md).
- Releases follow semantic versioning and are tagged `vX.Y.Z`.
- Projects pin a version and upgrade through a reviewed pull request (`ai-enablement.ps1 update -Version X.Y.Z`).

## Guiding principles

- Instruction files are guidance, not enforcement: enforce rules programmatically wherever possible.
- Keep context concise and validated; do not generate hundreds of pages of documentation.
- Measure engineering outcomes, not tokens, prompts or lines of AI-generated code.
- Humans remain accountable for every merged change.
