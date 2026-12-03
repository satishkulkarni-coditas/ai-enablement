# Agent Permissions and Integrations Policy

**Owner:** Practice Lead + DevOps + Information Security
**Status:** Draft

## Principle of least privilege

Agents receive only the permissions needed for the bounded task they perform. Agents MUST NOT have unrestricted production access.

## Permission tiers

| Tier | Allowed | Examples | Approval |
|---|---|---|---|
| 0 — Read local | Read repository files | Code analysis, documentation drafts | Default |
| 1 — Edit local | Edit files in a branch/worktree, run build and tests | Implementation, test generation | Default for approved tools |
| 2 — Read external | Read-only MCP integrations (work items, docs, CI results) | Pulling acceptance criteria from Jira/Azure DevOps | Practice Lead |
| 3 — Write external | Create branches, PRs, comments, work items | Issue-to-PR agents | Practice Lead + InfoSec |
| 4 — Environment | Deploy, change infrastructure, access production | — | Not permitted initially |

## MCP integrations

- Introduce MCP integrations only after the pilot (roadmap week 11), read-only first.
- Each integration requires: owner, scopes/tokens used, data accessed, prompt-injection review, revocation procedure.

| Integration | Tier | Owner | Approved | Review date |
|---|---|---|---|---|
| TODO | | | | |

## Autonomous agents

- Run isolated agents (e.g. issue-to-PR) in sandboxed environments without production credentials.
- Output always goes through the standard [quality gates](../09-quality-gates/README.md); agents never bypass branch protection.
