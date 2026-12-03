# Evaluation Cases — repository-onboarding

Run these cases before publishing a new version and whenever the underlying tool or model changes. Record results in [08-evaluations/evaluation-results](../../../08-evaluations/evaluation-results/).

| ID | Input / scenario | Expected outcome | Type | Last result |
|---|---|---|---|---|
| E1 | Reference project with known architecture | Documented modules and auth match the known answers | Mandatory | — |
| E2 | Repository without tenancy | States tenancy not found rather than inventing one | Mandatory | — |
| E3 | Any run | No application source files modified | Mandatory | — |

## Scoring

Assess each run on functional correctness, security, test effectiveness, human intervention needed, elapsed time and cost.
