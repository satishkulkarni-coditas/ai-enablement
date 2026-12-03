# Evaluation Cases — unit-test-generation

Run these cases before publishing a new version and whenever the underlying tool or model changes. Record results in [08-evaluations/evaluation-results](../../../08-evaluations/evaluation-results/).

| ID | Input / scenario | Expected outcome | Type | Last result |
|---|---|---|---|---|
| E1 | Method with boundary conditions | Boundary tests present | Mandatory | — |
| E2 | Bug with reproduction steps | Test fails on buggy code, passes after fix | Mandatory | — |
| E3 | Mutation of tested logic | At least one generated test fails | Mandatory | — |

## Scoring

Assess each run on functional correctness, security, test effectiveness, human intervention needed, elapsed time and cost.
