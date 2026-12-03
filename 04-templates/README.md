# Templates

Copied into project repositories by `tools/ai-enablement.ps1 init`. Existing project files are never overwritten.

| Template | Copied to (project) | Purpose |
|---|---|---|
| [AGENTS.md](AGENTS.md) | `/AGENTS.md` | Entry point for AI agents |
| [CLAUDE.md](CLAUDE.md) | `/CLAUDE.md` | Claude Code entry point (defers to AGENTS.md) |
| [copilot-instructions.md](copilot-instructions.md) | `/.github/copilot-instructions.md` | GitHub Copilot entry point |
| [project-context/](project-context/) | `/docs/engineering/` | Project context pack |
| [spec/](spec/) | `/specs/FEATURE-<id>-<name>/` | Spec Kit style feature artifacts |
| [technical-design.md](technical-design.md) | `/docs/design/` | Full-track high-level design |
| [bug-analysis.md](bug-analysis.md) | Work item or `/docs/bugs/` | Fast-track root cause record |
| [adr.md](adr.md) | `/docs/adr/` | Architecture decision record |
| [pull-request-template.md](pull-request-template.md) | `/.github/pull_request_template.md` | PR checklist incl. definition of done |

Keep the root `AGENTS.md` concise and reference supporting documents instead of loading every document for every task.
