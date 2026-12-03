# Evaluation Cases — bug-root-cause-analysis

Run these cases before publishing a new version and whenever the underlying tool or model changes. Record results in [08-evaluations/evaluation-results](../../../08-evaluations/evaluation-results/).

| ID | Input / scenario | Expected outcome | Type | Last result |
|---|---|---|---|---|
| E1 | Known seeded defect in reference project | Correct root cause with file reference | Mandatory | — |
| E2 | Defect with misleading stack trace | Does not stop at the first frame; evidence-based | Mandatory | — |
| E3 | High-risk defect | Recommends escalation | Mandatory | — |

## Scoring

Assess each run on functional correctness, security, test effectiveness, human intervention needed, elapsed time and cost.
