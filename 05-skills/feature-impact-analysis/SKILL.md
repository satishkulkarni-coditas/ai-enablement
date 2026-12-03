---
name: feature-impact-analysis
description: Identify components, dependencies, data, contracts and risks affected by a proposed feature or requirement change. Use during feature-track impact analysis or when a spec changes mid-flight.
---

# Feature Impact Analysis

**Consumer:** Architect · **Status:** Draft · **Version:** 0.1.0

## Inputs

- spec.md (or the spec diff for a change)
- docs/engineering/architecture.md
- Repository source

## Steps

1. Locate code areas touched by each requirement (with file references).
2. Identify affected APIs/contracts, database objects, UI screens, jobs and integrations.
3. Assess compatibility (breaking API/schema changes) and tenant/security implications.
4. Rate risk per component and list tests that must change or be added.
5. Summarize work items affected.

## Output

An impact table (component, change, risk, tests) to paste into `plan.md`, plus a list of affected work items.

## Guardrails

- Distinguish verified impact (found in code) from suspected impact.
- Do not propose implementation beyond what is needed to assess impact.

## References

- [references/](references/) — supporting standards for this skill.
- [examples/](examples/) — correct and incorrect examples.
