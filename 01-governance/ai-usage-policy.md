# AI Usage Policy

**Status:** Draft — requires Information Security and, where applicable, client approval
**Owner:** Practice Lead + Information Security
**Review cadence:** Quarterly, or when tools or client contracts change

## 1. Purpose

Define the boundaries within which AI tools may be used for software engineering, so teams can adopt AI confidently while protecting clients, data and intellectual property.

## 2. Scope

Applies to all employees and contractors using AI tools for any SDLC activity: requirements, design, coding, testing, review, documentation and operations.

## 3. Approved accounts and tools

- Use only tools listed in [approved-tools.md](approved-tools.md).
- Use only **enterprise accounts** provisioned by the organization. Personal accounts MUST NOT be used with client or company source code.
- TODO: list how accounts are requested and revoked.

## 4. Client source code

- AI tools may process client code only where the client contract permits it.
- TODO: maintain a per-client register of permitted tools (link).

## 5. Confidential information

- Do not paste credentials, keys, tokens or connection strings into any AI tool.
- Classify data before sharing it with an AI tool; see [data-security-policy.md](data-security-policy.md).

## 6. Production data

- Production data MUST NOT be provided to AI tools unless explicitly approved and anonymized.
- Agents MUST NOT have unrestricted production access; see [agent-permissions-policy.md](agent-permissions-policy.md).

## 7. Intellectual property

- TODO: state ownership of AI-assisted output and licence-compliance expectations (e.g. checking generated code for verbatim third-party code).

## 8. Data retention

- TODO: document retention and training-opt-out settings for each approved tool.

## 9. Execution permissions

- Agents run with the minimum permissions necessary for the task.
- Commands that modify shared environments, deploy or delete data require human confirmation.

## 10. Human accountability

- The person who submits a change is accountable for it, regardless of how it was produced.
- Every merged change requires an accountable human reviewer (see [definition of done](../09-quality-gates/definition-of-done.md)).

## 11. External integrations

- Review every external tool integration (MCP servers, plugins, extensions) for prompt-injection and data-leakage risks before approval.

## 12. Reporting and exceptions

- Report suspected misuse or data exposure to: TODO.
- Exceptions require written approval from: TODO.

## References

- [DORA AI Capabilities Model](https://dora.dev/ai/capabilities-model/report/) — a clear, communicated AI policy is a foundational capability.
