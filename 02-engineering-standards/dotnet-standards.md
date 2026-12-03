# .NET Engineering Standards

**Owner:** Senior .NET Developer
**Status:** Draft — capture existing team conventions before adding new rules

Use **MUST** for rules, **SHOULD** for recommendations. For each rule that can be automated, add the enforcement mechanism.

## Solution structure

- TODO: standard project layout (e.g. Api / Application / Domain / Infrastructure / Tests).
- Module boundaries MUST be respected — enforced by architecture tests (NetArchTest or ArchUnitNET).

## Language and style

- Follow `.editorconfig` and Roslyn analyzers; warnings treated as errors in CI (TODO: confirm level).
- Nullable reference types enabled for new projects.
- Async all the way; no `.Result` / `.Wait()` on tasks.

## API design

- TODO: routing, versioning, problem details for errors, pagination, validation.
- Every endpoint MUST enforce authorization explicitly (see [security standards](security-standards.md)).

## Dependency injection and configuration

- Use the Options pattern with validation on startup.
- TODO: registration conventions.

## Data access

- See [database standards](database-standards.md).
- TODO: EF Core / Dapper conventions, transaction patterns.

## Error handling and logging

- TODO: exception handling middleware, structured logging, correlation IDs.
- Never log secrets or personal data.

## Testing

- See [testing standards](testing-standards.md).

## Enforcement

| Rule | Mechanism |
|---|---|
| Coding standards | Roslyn analyzers, `.editorconfig` |
| Module boundaries | NetArchTest / ArchUnitNET |
| Vulnerable packages | Dependency scanning |
