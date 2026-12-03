# Workflow Implementation with GitHub Spec Kit

Use [GitHub Spec Kit](https://github.com/github/spec-kit) as the initial execution framework. Use [AWS AI-DLC](https://github.com/awslabs/aidlc-workflows) as a reference for the broader methodology.

| Activity | Responsible | Output |
|---|---|---|
| Constitution | Architect | Engineering principles |
| Specify | Business Analyst | `spec.md` |
| Clarify | BA + Product Owner | Refined requirements |
| Plan | Architect / Technical Lead | `plan.md` |
| Tasks | Technical Lead | `tasks.md` |
| Analyze | Technical Lead + QA | Consistency and gap analysis |
| Implement | Developers | Code and tests |
| Verification | QA + Reviewers | Validation evidence |

## Notes

- Verification is an explicit **team** responsibility, not necessarily a standalone command in every framework version.
- Require meaningful test generation and execution through the [testing standards](../02-engineering-standards/testing-standards.md).
- Do not make a single developer responsible for the entire workflow.
- The project constitution SHOULD reference the organization standards in [02-engineering-standards](../02-engineering-standards/).
- TODO: pin the Spec Kit version used by pilots and validate command names against it.

## Artifact layout

```text
specs/FEATURE-<id>-<name>/
├── spec.md
├── plan.md
├── data-model.md
├── tasks.md
└── contracts/
    └── <name>-api.yaml
```

Templates: [04-templates/spec](../04-templates/spec/).
