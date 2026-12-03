# Feature Development — Feature Track

**Use when:** an enhancement to an existing application.
**Owner:** Practice Lead + Architect + BA Lead + QA Lead

## Stages

| Stage | Responsible | Output | AI assistance (skill) |
|---|---|---|---|
| Requirement refinement | BA + Product Owner | Feature specification | requirement-analysis, acceptance-criteria-generation |
| Impact analysis | Architect / Technical Lead | Affected components, dependencies and risks | feature-impact-analysis |
| Technical planning | Technical Lead | Implementation plan and API contracts | technical-design-generation |
| Task decomposition | Technical Lead + Developers | Independently executable tasks | — |
| Implementation | Developers | Code and automated tests | dotnet-api-development, unit-test-generation |
| Verification | QA + Reviewers | Acceptance tests and PR review | test-scenario-generation, code-review |
| Release | DevOps | Deployment and documentation update | — |

## Parallel work

- Publish approved API contracts before parallel work so frontend and QA can use mocks.
- Developers use separate branches or Git worktrees.
- Different people may use different approved AI tools; collaboration happens through shared artifacts, not shared chat sessions.

## Artifacts

Artifacts are version-controlled alongside the code (see [spec templates](../04-templates/spec/)). Work items in Jira / Azure DevOps link to the specification and commits.

## Exit criteria

- [Definition of done](../09-quality-gates/definition-of-done.md) satisfied.
- Context documents updated if architecture, domain rules or constraints changed.
