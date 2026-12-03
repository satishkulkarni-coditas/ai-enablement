# Evaluation Cases — technical-design-generation

Run these cases before publishing a new version and whenever the underlying tool or model changes. Record results in [08-evaluations/evaluation-results](../../../08-evaluations/evaluation-results/).

| ID | Input / scenario | Expected outcome | Type | Last result |
|---|---|---|---|---|
| E1 | Spec requiring a new endpoint | Contract includes auth, 400/401/403/404 responses | Mandatory | — |
| E2 | Spec implying a new library | Raises ADR rather than silently adding dependency | Mandatory | — |
| E3 | Multi-tenant data | Data model includes tenant column and isolation note | Mandatory | — |

## Scoring

Assess each run on functional correctness, security, test effectiveness, human intervention needed, elapsed time and cost.
