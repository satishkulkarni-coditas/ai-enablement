---
name: repository-onboarding
description: Analyze an existing repository and draft its AI context pack (docs/engineering/* and a root AGENTS.md) without modifying application code. Use when onboarding a project to AI-assisted development.
---

# Repository Onboarding

**Consumer:** Architect · **Status:** Draft · **Version:** 0.1.0

## Inputs

- Repository source
- Context pack templates: 04-templates/project-context/
- AGENTS.md template

## Steps

1. Run the onboarding analysis prompt below.
2. Populate each project-context document; mark findings ✅ verified (with file references) or ❓ assumption.
3. Draft a concise root AGENTS.md linking to the documents.
4. List areas requiring human validation.
5. Hand over to the architect and technical lead for review before commit.

## Output

Draft files under `docs/engineering/` and a proposed `AGENTS.md`, with a validation checklist.

## Guardrails

- Do not modify application source code.
- Do not introduce new architecture or refactor.
- Provide source file references for important findings.

## Onboarding prompt

```text
Analyze this repository to prepare it for AI-assisted software development.

Do not modify any application source code.

Identify and document:
1. Application purpose and technology stack.
2. Solution structure and module responsibilities.
3. Architectural patterns and dependencies.
4. Authentication and authorization mechanisms.
5. Database access and transaction patterns.
6. Multi-tenancy and data isolation mechanisms.
7. Error handling and logging conventions.
8. Existing coding standards and reference implementations.
9. Build, run and testing commands.
10. Known architectural constraints and technical debt.

Create concise documentation under docs/engineering/ and propose a root
AGENTS.md file referencing the relevant documents.

Clearly distinguish verified findings from assumptions. Provide source file
references for important findings and identify areas requiring human validation.

Do not introduce new architecture or refactor existing code.
```

## References

- [references/](references/) — supporting standards for this skill.
- [examples/](examples/) — correct and incorrect examples.
