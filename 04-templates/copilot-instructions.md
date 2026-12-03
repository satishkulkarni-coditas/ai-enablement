<!-- Place at .github/copilot-instructions.md in the project repository. -->

# GitHub Copilot Instructions

This repository's shared AI instructions are in `AGENTS.md` at the repository root. Follow them.

Key rules (duplicated here because not every Copilot mode loads AGENTS.md):

- Stack: .NET TODO, Angular TODO, SQL Server TODO.
- Follow the standards in `.ai-enablement/standards/`.
- Every endpoint enforces authorization; every tenant-scoped query filters by tenant.
- Add or update tests for every behaviour change.
- Never commit secrets or use production data.
