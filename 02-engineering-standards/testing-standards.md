# Testing Standards

**Owner:** QA Lead
**Status:** Draft — capture existing team conventions before adding new rules

Use **MUST** for rules, **SHOULD** for recommendations. For each rule that can be automated, add the enforcement mechanism.

## Test strategy

| Level | Tooling | Expectation |
|---|---|---|
| Unit | xUnit | Business logic and edge cases |
| Integration | xUnit + TODO (e.g. Testcontainers) | Data access, tenancy, authorization |
| Contract | TODO | API compatibility against OpenAPI contracts |
| Architecture | NetArchTest / ArchUnitNET | Module boundaries |
| End-to-end | Playwright | Critical user journeys and acceptance criteria |

## Meaningful AI-generated tests

AI-generated tests MUST:

- Assert behaviour described in acceptance criteria, not implementation details.
- Fail when the behaviour is broken (verify by temporarily breaking the code or reviewing the assertion).
- Not be disabled, skipped or weakened to make a build pass.
- Be executed, with results visible in CI.

## Defects

- Where practical, reproduce a defect with a failing test before fixing it; keep it as a regression test.

## Test data

- Use synthetic or anonymized data only (see [data security policy](../01-governance/data-security-policy.md)).

## Coverage

- TODO: coverage expectations (prefer risk-based targets over a single global percentage).
