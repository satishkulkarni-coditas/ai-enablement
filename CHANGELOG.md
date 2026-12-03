# Changelog

All notable changes to this repository are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [0.2.0] - 2026-12-03

### Added
- Codex support: `ai-enablement.ps1` installs skills to `.agents/skills/`.
- `validate` warns when the Codex instruction chain (`AGENTS.md` / `AGENTS.override.md`, root to deepest directory) exceeds the 32 KiB default limit.

## [0.1.0] - 2026-12-03

### Added
- Initial repository structure derived from the AI Engineering Enablement guide.
- Governance, engineering standards, workflows and templates (starter content, TODOs open).
- Ten P0 skills in draft status.
- Quality gate definitions, pipeline and architecture test starters.
- Role-based training outlines, learning program and guild playbook.
- Evaluation, scorecard and ROI templates.
- `tools/ai-enablement.ps1` with `init`, `update` and `validate` commands.
