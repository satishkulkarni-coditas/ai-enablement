---
name: test-scenario-generation
description: Derive functional, negative, security and regression test scenarios from a spec and API contract, prioritized by risk, ready for manual or Playwright automation. Use when QA plans testing for a feature.
---

# Test Scenario Generation

**Consumer:** QA · **Status:** Draft · **Version:** 0.1.0

## Inputs

- spec.md acceptance criteria
- contracts/*.yaml
- Impact analysis from plan.md

## Steps

1. Map acceptance criteria to test scenarios.
2. Add negative, boundary, permission, cross-tenant and data-lifecycle scenarios.
3. Add regression scenarios for impacted existing functionality.
4. Prioritize by risk and mark automation candidates (Playwright / API tests).
5. Produce test data needs (synthetic only).

## Output

A scenario table: ID, scenario, type, priority, automation candidate, traceability to criteria.

## Guardrails

- Use synthetic data only.
- Do not assume behaviour not in the spec — raise questions.

## References

- [references/](references/) — supporting standards for this skill.
- [examples/](examples/) — correct and incorrect examples.
