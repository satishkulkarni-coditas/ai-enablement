# Contributing

This repository is shared by all delivery teams. Every change is reviewed before it is released.

## Who can contribute

Anyone. AI champions are expected to collect feedback from their projects and turn recurring improvements into contributions.

## Contribution flow

1. Open an issue/work item describing the problem, the evidence (project, task, failure) and the proposed change.
2. Create a branch: `feature/<area>-<short-name>` or `fix/<area>-<short-name>`.
3. Make a small, focused change. Do not mix unrelated assets in one pull request.
4. Update [CHANGELOG.md](CHANGELOG.md) under `[Unreleased]`.
5. Open a pull request. Required reviewers are defined in [CODEOWNERS](CODEOWNERS).
6. The practice lead (or delegate) approves inclusion in the next release.

## Adding or changing a skill

Follow the skill development lifecycle:

1. Identify a repetitive engineering activity.
2. Capture expert knowledge and reference implementations (`references/`, `examples/`).
3. Package it as a skill: `SKILL.md` with instructions, inputs, steps and expected output.
4. Evaluate it against known correct and incorrect implementations (`evaluations/test-cases.md`).
5. Record results in [08-evaluations/evaluation-results](08-evaluations/evaluation-results/).
6. Publish an approved, versioned release; collect failures and improve.

A skill is **Published** only when all mandatory evaluation cases pass.

## Writing guidelines

- Prefer concise, verifiable statements over long prose.
- Distinguish rules (MUST), recommendations (SHOULD) and options (MAY).
- Link to an enforcement mechanism in [09-quality-gates/enforcement-rules.md](09-quality-gates/enforcement-rules.md) wherever a rule can be automated.
- Never include client code, credentials, production data or confidential information.

## Releases

1. Move `[Unreleased]` entries to a new version section in `CHANGELOG.md`.
2. Update [VERSION](VERSION).
3. Tag the release `vX.Y.Z` and announce it in the AI Engineering Guild.
