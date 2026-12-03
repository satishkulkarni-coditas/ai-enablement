---
name: bug-root-cause-analysis
description: Investigate a defect with evidence — reproduce, trace code paths, logs and data — to a verified root cause and a minimal fix plan. Use in the fast-track bug workflow.
---

# Bug Root Cause Analysis

**Consumer:** Developer · **Status:** Draft · **Version:** 0.1.0

## Inputs

- Defect report with reproduction steps
- Logs, stack traces, screenshots
- Repository source and docs/engineering/*

## Steps

1. Restate expected vs actual behaviour.
2. Reproduce the defect, or explain why it cannot be reproduced.
3. Trace the code path; form hypotheses and test each with evidence.
4. Identify the verified root cause with file:line references.
5. Propose the minimal fix and a regression test; assess whether to escalate to the feature track.
6. Fill in the bug analysis template.

## Output

A completed `bug-analysis.md` (04-templates) with evidence, root cause, fix scope and regression test.

## Guardrails

- Do not fix symptoms without a verified cause.
- During critical incidents, mitigation comes first.
- Mark unverified hypotheses clearly.

## References

- [references/](references/) — supporting standards for this skill.
- [examples/](examples/) — correct and incorrect examples.
