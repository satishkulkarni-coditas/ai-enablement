# Evaluation Cases — feature-impact-analysis

Run these cases before publishing a new version and whenever the underlying tool or model changes. Record results in [08-evaluations/evaluation-results](../../../08-evaluations/evaluation-results/).

| ID | Input / scenario | Expected outcome | Type | Last result |
|---|---|---|---|---|
| E1 | Change to a shared DTO | Identifies all consumers incl. frontend and contract tests | Mandatory | — |
| E2 | Schema change | Flags migration and backward-compatibility risk | Mandatory | — |
| E3 | Isolated UI-only change | Low risk, no false backend impacts | Mandatory | — |

## Scoring

Assess each run on functional correctness, security, test effectiveness, human intervention needed, elapsed time and cost.
