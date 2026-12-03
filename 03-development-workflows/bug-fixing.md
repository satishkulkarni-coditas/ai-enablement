# Bug Fixing — Fast Track

**Use when:** a scoped defect. Escalate complex or high-risk changes to the feature or full track.
**Owner:** Practice Lead + Architect + BA Lead + QA Lead

## Stages

| Stage | Responsible | Output | AI assistance (skill) |
|---|---|---|---|
| Defect triage | QA + Technical Lead | Reproduction steps and severity | — |
| Investigation | Developer | Root cause and supporting evidence | bug-root-cause-analysis |
| Fix planning | Developer | Scope and proposed correction | bug-root-cause-analysis |
| Regression test | Developer / QA | Failing test or reproducible scenario | unit-test-generation |
| Implementation | Developer | Minimal corrective change | — |
| Verification | QA + Reviewer | Regression results and approval | code-review |
| Release | DevOps | Fix deployment and ticket closure | — |

## Rules

- Where practical, reproduce the defect before implementing a fix.
- Keep the change minimal; record the root cause using the [bug analysis template](../04-templates/bug-analysis.md).
- **Critical incidents:** prioritize mitigation and service restoration; perform root cause analysis and permanent correction afterward.

## Artifacts

Artifacts are version-controlled alongside the code (see [spec templates](../04-templates/spec/)). Work items in Jira / Azure DevOps link to the specification and commits.

## Exit criteria

- [Definition of done](../09-quality-gates/definition-of-done.md) satisfied.
- Context documents updated if architecture, domain rules or constraints changed.
