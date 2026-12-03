# Evaluation Cases — acceptance-criteria-generation

Run these cases before publishing a new version and whenever the underlying tool or model changes. Record results in [08-evaluations/evaluation-results](../../../08-evaluations/evaluation-results/).

| ID | Input / scenario | Expected outcome | Type | Last result |
|---|---|---|---|---|
| E1 | Spec with role-based access | Includes unauthorized-role scenarios | Mandatory | — |
| E2 | Multi-tenant feature | Includes cross-tenant access scenario | Mandatory | — |
| E3 | Untestable requirement ("system should be fast") | Flagged as not testable; suggests measurable NFR | Mandatory | — |

## Scoring

Assess each run on functional correctness, security, test effectiveness, human intervention needed, elapsed time and cost.
