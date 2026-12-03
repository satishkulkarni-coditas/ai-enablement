---
name: acceptance-criteria-generation
description: Generate testable Given/When/Then acceptance criteria from a feature specification, covering happy paths, edge cases, permissions and errors. Use when a spec needs acceptance criteria or QA needs a criteria review.
---

# Acceptance Criteria Generation

**Consumer:** BA / QA · **Status:** Draft · **Version:** 0.1.0

## Inputs

- spec.md (functional requirements and business rules)
- docs/engineering/security.md for roles and permissions

## Steps

1. Map each FR and BR to at least one scenario.
2. Add negative scenarios: invalid input, unauthorized role, other tenant's data, concurrency, empty states.
3. Write scenarios in Gherkin with concrete, observable outcomes.
4. Produce a traceability table FR/BR → scenarios.
5. List requirements that cannot be expressed as testable criteria.

## Output

Gherkin scenarios to paste into `spec.md` plus a traceability table.

## Guardrails

- Each scenario must be independently verifiable.
- Avoid implementation details (UI element IDs, SQL) in criteria.
- Do not add behaviour not present in the spec — raise it as a question.

## References

- [references/](references/) — supporting standards for this skill.
- [examples/](examples/) — correct and incorrect examples.
