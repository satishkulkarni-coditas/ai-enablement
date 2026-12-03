---
name: requirement-analysis
description: Refine raw business requirements into a structured feature specification, detecting ambiguity, gaps and conflicting rules. Use when a BA has a new requirement, PRD excerpt or stakeholder notes to turn into spec.md.
---

# Requirement Analysis

**Consumer:** BA · **Status:** Draft · **Version:** 0.1.0

## Inputs

- Raw requirement, PRD excerpt or meeting notes
- docs/engineering/domain-overview.md
- Related existing specs (if any)

## Steps

1. Restate the business goal and actors in one paragraph.
2. Extract functional requirements (FR-n) and business rules (BR-n).
3. List ambiguities, missing scenarios (errors, permissions, edge cases, data lifecycle) and conflicts as open questions.
4. Identify non-functional and compliance requirements that apply.
5. Draft spec.md using the organization spec template; leave unresolved items in Open questions — do not invent answers.

## Output

A draft `spec.md` following `04-templates/spec/spec.md`, plus a prioritized list of open questions for the Product Owner.

## Guardrails

- Never invent business rules; mark assumptions explicitly.
- Use domain glossary terms consistently.
- Flag regulatory topics (e.g. DPDP, privacy) for legal/business validation.

## References

- [references/](references/) — supporting standards for this skill.
- [examples/](examples/) — correct and incorrect examples.
