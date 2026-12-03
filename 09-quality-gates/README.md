# Quality Gates

Reliably validate AI-generated work using deterministic controls and human accountability.

```mermaid
flowchart TD
    A[AI self-verification against specification] --> B[Automated verification]
    B --> C[AI-assisted review]
    C --> D[Human approval]
    D --> E[Merge and release]
    B -->|Failure| F[Correct and rerun]
    C -->|Issues| F
    D -->|Rejected| F
    F --> A
```

| Gate | Verification |
|---|---|
| AI self-verification | Compare changes against specifications, standards and acceptance criteria |
| Automated verification | Build, unit tests, integration tests, architecture tests, linting and security scans |
| AI-assisted review | Identify potential defects, missing scenarios and architectural violations |
| Human approval | Validate business correctness, security, risk and maintainability |

## Contents

- [definition-of-done.md](definition-of-done.md)
- [enforcement-rules.md](enforcement-rules.md)
- [pipeline-templates/](pipeline-templates/)
- [architecture-tests/](architecture-tests/)

An instruction file is guidance, not an enforcement boundary. AI review does not replace tests or accountable human review. Keep changes small and reviewable.

Security requirements and sufficient automated verification must be in place **before** pilot code is merged or released.
