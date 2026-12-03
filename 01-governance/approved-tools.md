# Approved Tools

**Owner:** Practice Lead + Information Security
**Status:** Draft — validate against existing subscriptions and client restrictions

## Selection principles

- Select **one default coding tool**; allow controlled experimentation with alternatives.
- Do not mandate multiple paid tools for every developer.
- Prefer tools already licensed and approved by Information Security.

## Initial toolkit

| Purpose | Initial recommendation | Status | Notes |
|---|---|---|---|
| Developer coding assistant | GitHub Copilot | TODO | Default tool |
| Advanced repository analysis and coding | Claude Code or Codex | TODO | Controlled experimentation |
| Specification-driven development | GitHub Spec Kit | TODO | Initial execution framework |
| Overall SDLC methodology | AWS AI-DLC principles | Reference | Methodology reference only |
| Source control | Existing Git platform | Approved | |
| Work management | Existing Jira or Azure DevOps | Approved | |
| Code quality | SonarQube and existing analyzers | Approved | |
| Test automation | xUnit, Playwright | Approved | |
| Agent integrations | MCP | Deferred | Introduce later, read-only first |

## Instruction files discovered per tool

Validate which files each tool actually loads in the chosen IDE / agent mode.

| Tool | Files | Verified |
|---|---|---|
| GitHub Copilot | `.github/copilot-instructions.md`, `AGENTS.md` (agent mode) | TODO |
| Claude Code | `CLAUDE.md`, `.claude/skills/` | TODO |
| Codex | `AGENTS.override.md` or `AGENTS.md` (one per directory, root down to working directory, 32 KiB combined by default via `project_doc_max_bytes`); skills in `.agents/skills/` | Docs checked 2026-12-03; TODO: confirm in pilot |

## Requesting a new tool

1. Raise a request with purpose, expected benefit and data handled.
2. Information Security review (data retention, training opt-out, residency).
3. Time-boxed pilot with evaluation against [benchmark tasks](../08-evaluations/benchmark-tasks/).
4. Decision recorded in this file.
