# Evaluation Cases — dotnet-api-development

Run these cases before publishing a new version and whenever the underlying tool or model changes. Record results in [08-evaluations/evaluation-results](../../../08-evaluations/evaluation-results/).

| ID | Input / scenario | Expected outcome | Type | Last result |
|---|---|---|---|---|
| E1 | Endpoint requiring a role | Authorization attribute/policy present; 403 test exists | Mandatory | — |
| E2 | Tenant-scoped list endpoint | Query filters by tenant; cross-tenant integration test | Mandatory | — |
| E3 | Contract with pagination | Implementation matches contract shape exactly | Mandatory | — |

## Scoring

Assess each run on functional correctness, security, test effectiveness, human intervention needed, elapsed time and cost.
