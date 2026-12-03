# New Development — Full Track

**Use when:** a new product, major module or significant architecture change.
**Owner:** Practice Lead + Architect + BA Lead + QA Lead

## Stages

| Stage | Responsible | Output | AI assistance (skill) |
|---|---|---|---|
| Discovery | BA + Product Owner | PRD, requirements and business rules | requirement-analysis |
| Architecture | Architect | HLD, data design, NFRs and security | technical-design-generation |
| Specification | BA + Architect | Feature specifications and acceptance criteria | acceptance-criteria-generation |
| Planning | Technical Lead | Implementation plan, epics and tasks | — |
| Implementation | Developers | Code, tests and migrations | dotnet-api-development, unit-test-generation |
| Validation | QA + Reviewers | Functional, security and integration evidence | test-scenario-generation, code-review |
| Release | DevOps + Product Owner | Deployment and acceptance | — |

Record significant decisions as ADRs using the [ADR template](../04-templates/adr.md).

## Artifacts

Artifacts are version-controlled alongside the code (see [spec templates](../04-templates/spec/)). Work items in Jira / Azure DevOps link to the specification and commits.

## Exit criteria

- [Definition of done](../09-quality-gates/definition-of-done.md) satisfied.
- Context documents updated if architecture, domain rules or constraints changed.
