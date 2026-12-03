---
name: code-review
description: Review a pull request or diff against the spec, organization standards and project context to find defects, missing scenarios, security issues and architectural violations. Use before human review.
---

# Code Review

**Consumer:** Developer · **Status:** Draft · **Version:** 0.1.0

## Inputs

- Diff or PR
- Linked spec.md / plan.md
- AGENTS.md and docs/engineering/*
- 02-engineering-standards/*

## Steps

1. Check the change against acceptance criteria — missing or extra behaviour.
2. Check correctness: edge cases, error handling, null handling, concurrency.
3. Check security: authorization, tenant isolation, input validation, secrets, logging of sensitive data.
4. Check architecture: module boundaries, patterns, dependencies.
5. Check tests: meaningful assertions, coverage of new behaviour, no weakened tests.
6. Report findings ranked by severity with file:line and a suggested fix.

## Output

A findings list: severity (blocker / major / minor / nit), location, issue, suggestion.

## Guardrails

- Report only issues you can point to in the diff; mark uncertain findings.
- AI review does not replace tests or accountable human review.

## References

- [references/](references/) — supporting standards for this skill.
- [examples/](examples/) — correct and incorrect examples.
