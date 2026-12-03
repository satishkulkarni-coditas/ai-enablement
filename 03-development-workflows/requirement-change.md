# Requirement Change Process

Requirements change. Changes flow through the shared artifacts so every person and AI agent works from the same source of truth.

1. **BA** updates the specification (`spec.md`).
2. **Product Owner** approves the change.
3. **Technical Lead** performs AI-assisted impact analysis (skill: `feature-impact-analysis`).
4. Update the plan, API contract and affected work items.
5. **Developers** synchronize with the revised specification.
6. **QA** updates affected test scenarios.

## Single source of truth

| Information | Source of truth |
|---|---|
| Work status and assignment | Azure DevOps / Jira |
| Feature behaviour | Version-controlled specification |
| Architecture | Architecture documents and ADRs |
| API behaviour | OpenAPI contracts |
| Implementation | Git repository |
| Test results | CI/CD pipeline |
| AI instructions | Repository context files |
| Organization standards | Central enablement repository |
