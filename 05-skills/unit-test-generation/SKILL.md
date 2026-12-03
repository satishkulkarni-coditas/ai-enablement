---
name: unit-test-generation
description: Generate meaningful xUnit tests for .NET code that assert behaviour from acceptance criteria, including edge cases and regression tests for defects. Use when adding or fixing code.
---

# Unit Test Generation

**Consumer:** Developer · **Status:** Draft · **Version:** 0.1.0

## Inputs

- Code under test
- Acceptance criteria or bug analysis
- docs/engineering/testing-guide.md
- 02-engineering-standards/testing-standards.md

## Steps

1. Identify behaviours to test from acceptance criteria (not from implementation).
2. Follow existing test project conventions (naming, builders, mocking).
3. Write tests for happy path, boundaries, invalid input and error handling.
4. For defects, write a test that fails before the fix.
5. Run the tests and confirm they fail when the behaviour is broken.

## Output

Test code plus a short list of behaviours covered and not covered.

## Guardrails

- No assertion-free or tautological tests.
- Do not modify production code to make tests pass unless that is the task.
- Never skip or weaken existing tests.

## References

- [references/](references/) — supporting standards for this skill.
- [examples/](examples/) — correct and incorrect examples.
