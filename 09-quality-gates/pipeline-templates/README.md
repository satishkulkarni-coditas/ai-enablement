# Pipeline Templates

Starter PR validation pipelines for a .NET + Angular repository. Adjust paths, versions and tooling to the project.

| File | Platform |
|---|---|
| [github-actions-pr-validation.yml](github-actions-pr-validation.yml) | GitHub Actions (`.github/workflows/`) |
| [azure-pipelines-pr-validation.yml](azure-pipelines-pr-validation.yml) | Azure DevOps |

Both run: restore → build (warnings as errors) → unit/integration/architecture tests → Angular lint and tests → dependency vulnerability check. Secret scanning, SonarQube and AI-assisted review are platform-specific and marked TODO.
