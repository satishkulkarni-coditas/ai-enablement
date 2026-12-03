# AGENTS.md

<!-- Keep this file short (aim for under ~100 lines). Link to details instead of copying them. -->

## Project

- **Purpose:** TODO one-sentence description of the application.
- **Stack:** .NET TODO, Angular TODO, SQL Server TODO.
- **Enablement version:** see `.ai-enablement/version`.

## Context — read what the task needs

| Topic | Document |
|---|---|
| Architecture and module boundaries | [docs/engineering/architecture.md](docs/engineering/architecture.md) |
| Business terminology | [docs/engineering/domain-overview.md](docs/engineering/domain-overview.md) |
| Authentication and authorization | [docs/engineering/security.md](docs/engineering/security.md) |
| Data access and database | [docs/engineering/database.md](docs/engineering/database.md) |
| Build and run | [docs/engineering/development-guide.md](docs/engineering/development-guide.md) |
| Testing | [docs/engineering/testing-guide.md](docs/engineering/testing-guide.md) |
| Known constraints and tech debt | [docs/engineering/known-constraints.md](docs/engineering/known-constraints.md) |
| Organization standards | `.ai-enablement/standards/` |

## Commands

```bash
# TODO: verify each command
dotnet build
dotnet test
npm ci && npm run lint && npm test
```

## Rules

- Follow the workflow for the change type: feature specs live in `specs/`.
- Do not change public API contracts in `specs/**/contracts/` without an approved spec change.
- Every endpoint enforces authorization; every tenant-scoped query filters by tenant.
- Add or update tests for every behaviour change; never disable or weaken tests to pass a build.
- Never commit secrets; never use production data.
- Keep changes small and reviewable.

## Do not

- Introduce new architecture, frameworks or packages without an approved design.
- Modify generated files: TODO list paths.
