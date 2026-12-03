---
name: dotnet-api-development
description: Implement an ASP.NET Core API task from an approved plan and contract following project patterns, with authorization, validation, tenant isolation and tests. Use when implementing backend tasks.
---

# .NET API Development

**Consumer:** Developer · **Status:** Draft · **Version:** 0.1.0

## Inputs

- Task from tasks.md
- plan.md and contracts/*.yaml
- docs/engineering/architecture.md, security.md, database.md
- 02-engineering-standards/dotnet-standards.md

## Steps

1. Find and follow the project's reference implementation for a similar endpoint.
2. Implement the endpoint exactly as the contract defines.
3. Enforce authorization and tenant filtering explicitly.
4. Add validation and consistent error responses (problem details).
5. Add unit and integration tests, including unauthorized and cross-tenant cases.
6. Run build, analyzers and tests; self-verify against acceptance criteria.

## Output

Code, migrations (if needed) and tests in a focused branch, plus a short self-verification note for the PR.

## Guardrails

- Do not change the contract without an approved spec change.
- No new packages without approval.
- Never disable analyzers or tests.

## References

- [references/](references/) — supporting standards for this skill.
- [examples/](examples/) — correct and incorrect examples.
