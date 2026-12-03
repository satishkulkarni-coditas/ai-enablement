---
name: technical-design-generation
description: Draft plan.md, data-model.md and OpenAPI contracts (or an HLD for the full track) from an approved specification and project context. Use after a spec is approved.
---

# Technical Design Generation

**Consumer:** Architect · **Status:** Draft · **Version:** 0.1.0

## Inputs

- Approved spec.md
- docs/engineering/* context pack
- Organization standards in 02-engineering-standards

## Steps

1. Confirm the spec is approved; list any blocking open questions.
2. Propose the technical approach following existing patterns and reference implementations.
3. Draft the data model with tenancy and migration notes.
4. Draft OpenAPI contracts with explicit security requirements and error responses.
5. Document security, testing, rollout and rollback considerations.
6. Record significant decisions as ADR drafts.

## Output

Drafts of `plan.md`, `data-model.md`, `contracts/*.yaml` (or `technical-design.md` for full track).

## Guardrails

- Reuse existing architecture; no new frameworks without an ADR.
- Contracts must declare authorization and error responses.
- Architect reviews and approves before tasks are created.

## References

- [references/](references/) — supporting standards for this skill.
- [examples/](examples/) — correct and incorrect examples.
