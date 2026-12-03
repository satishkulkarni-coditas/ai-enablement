# Security Standards

**Owner:** Architect + Information Security
**Status:** Draft — capture existing team conventions before adding new rules

Use **MUST** for rules, **SHOULD** for recommendations. For each rule that can be automated, add the enforcement mechanism.

## Authentication and authorization

- TODO: identity provider, token validation, roles/policies.
- Authorization MUST be explicit on every endpoint; default deny.

## Tenant isolation

- TODO: tenant resolution and enforcement points.

## Secrets

- Secrets MUST NOT be committed; use a secret store (TODO: Key Vault / other).

## Input validation and output encoding

- Validate all external input; follow OWASP Top 10 / ASVS (TODO: target level).

## Dependencies

- Only approved package sources; vulnerable dependencies block merge above severity TODO.

## AI-specific

- AI-generated code receives the same security review as human-written code.
- Agents follow the [agent permissions policy](../01-governance/agent-permissions-policy.md).

## Enforcement

| Rule | Mechanism |
|---|---|
| No committed credentials | Secret scanning |
| No insecure dependencies | Dependency scanning |
| Cross-tenant access | Integration tests |
| Static analysis | SonarQube / security analyzers |
