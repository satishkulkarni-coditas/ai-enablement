# ROI Model

## Formulas

```text
Monthly recovered capacity = team size × net hours saved/week × 4.33
Monthly capacity value     = recovered capacity × engineering cost/hour
Monthly program cost       = team size × monthly AI cost/person + enablement overhead
Net capacity value         = monthly capacity value − monthly program cost
Capacity benefit vs cost % = net capacity value / program cost × 100
```

## Inputs

| Input | Illustrative assumption | Actual |
|---|---:|---:|
| Team size | 30 | |
| Net time saved per person per week | 3 hours | |
| Engineering cost per hour | INR 1,500 | |
| Monthly AI cost per person | INR 3,000 | |
| Monthly enablement overhead | INR 30,000 | |
| Average weeks per month | 4.33 | 4.33 |

## Illustrative results

| Result | Illustrative value | Actual |
|---|---:|---:|
| Monthly recovered capacity | 389.7 hours | |
| Monthly capacity value | INR 584,550 | |
| Monthly program cost | INR 120,000 | |
| Net monthly capacity value | INR 464,550 | |
| Capacity benefit relative to cost | 387.1% | |

## Caveats

- Recovered capacity is not necessarily cash savings.
- Use **measured net** savings after review and rework, include actual program costs, and confirm recovered time is used productively.
