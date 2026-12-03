# Development Workflows

Introduce AI-enabled activities into the existing Agile SDLC without unnecessarily replacing it. Choose the workflow by the **scope and risk** of the change.

| Track | Use when | Workflow |
|---|---|---|
| Full | New product, major module, significant architecture change | [new-development.md](new-development.md) |
| Feature | Enhancement to an existing application | [feature-development.md](feature-development.md) |
| Fast | Scoped defect | [bug-fixing.md](bug-fixing.md) |
| Modernization | Upgrading or restructuring legacy .NET code | [legacy-modernization.md](legacy-modernization.md) |

Supporting processes:

- [spec-kit-mapping.md](spec-kit-mapping.md) — how the tracks map to GitHub Spec Kit activities.
- [requirement-change.md](requirement-change.md) — how to handle requirement changes mid-flight.

Escalate a fast-track defect to the feature or full track if it turns out to be complex or high-risk.

All tracks end with the [quality gates](../09-quality-gates/README.md) and the [definition of done](../09-quality-gates/definition-of-done.md).
