# Legacy Modernization

**Use when:** upgrading framework versions (e.g. .NET Framework to modern .NET), restructuring legacy modules or replacing obsolete dependencies.
**Owner:** Architect + Senior .NET Developer
**Status:** Draft — the source guide lists *Legacy .NET modernization* as a P1 skill; refine after pilots.

## Stages

| Stage | Responsible | Output | AI assistance |
|---|---|---|---|
| Assessment | Architect | Inventory of projects, dependencies, blockers, test coverage | repository-onboarding |
| Strategy | Architect + Technical Lead | Target architecture, incremental migration plan, ADR | technical-design-generation |
| Safety net | Developers + QA | Characterization tests for behaviour to preserve | unit-test-generation, test-scenario-generation |
| Incremental migration | Developers | Small, independently releasable steps | P1: legacy-dotnet-modernization (TODO) |
| Verification | QA + Reviewers | Regression, performance and compatibility evidence | code-review |
| Release | DevOps | Staged rollout with rollback plan | — |

## Rules

- Add characterization tests before changing behaviour-critical legacy code.
- Prefer incremental, reversible steps over big-bang rewrites.
- Preserve API compatibility unless a breaking change is approved — enforced by contract tests.
