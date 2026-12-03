# Database Standards (SQL Server)

**Owner:** Senior .NET Developer + DBA
**Status:** Draft — capture existing team conventions before adding new rules

Use **MUST** for rules, **SHOULD** for recommendations. For each rule that can be automated, add the enforcement mechanism.

## Naming

- TODO: tables, columns, keys, indexes, constraints.

## Schema changes

- All schema changes MUST be delivered as versioned migrations reviewed in a pull request.
- Migrations MUST be backward compatible with the currently deployed application version (TODO: confirm deployment model).

## Queries

- Parameterize all queries; no string-concatenated SQL.
- Avoid N+1 queries; apply row limits; prefer set-based operations.
- TODO: indexing and query-plan review expectations.

## Multi-tenancy and data isolation

- TODO: document tenancy model (column, schema or database per tenant).
- Every tenant-scoped query MUST filter by tenant — verified by integration tests.

## Transactions

- TODO: transaction boundaries and isolation levels.

## Enforcement

| Rule | Mechanism |
|---|---|
| Cross-tenant access prevented | Integration tests |
| Migration review | Pull request + branch protection |
