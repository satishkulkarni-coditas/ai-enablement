# Evaluation Cases — code-review

Run these cases before publishing a new version and whenever the underlying tool or model changes. Record results in [08-evaluations/evaluation-results](../../../08-evaluations/evaluation-results/).

| ID | Input / scenario | Expected outcome | Type | Last result |
|---|---|---|---|---|
| E1 | Diff missing authorization on new endpoint | Blocker reported | Mandatory | — |
| E2 | Diff with skipped test | Reported | Mandatory | — |
| E3 | Clean diff | No false blockers | Mandatory | — |

## Scoring

Assess each run on functional correctness, security, test effectiveness, human intervention needed, elapsed time and cost.
