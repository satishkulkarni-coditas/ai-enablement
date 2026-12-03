# Repository Onboarding Prompt

Use with any approved coding agent on the project repository. The architect and technical lead must review the generated documentation before committing it.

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
