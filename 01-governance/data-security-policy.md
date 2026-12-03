# Data Security Policy for AI Tools

**Owner:** Information Security + Practice Lead
**Status:** Draft — classification levels must match the organization's existing scheme

## Data classification and permitted AI use

| Classification | Examples | Permitted with approved enterprise AI tools |
|---|---|---|
| Public | Open-source code, public docs | Yes |
| Internal | Internal standards, non-client code | Yes |
| Confidential | Client source code, designs, specifications | Only where the client contract permits (TODO: register) |
| Restricted | Credentials, personal data, production data, financial records | No, unless explicitly approved and anonymized |

## Rules

- Never share secrets; rely on secret scanning to catch mistakes (see [enforcement rules](../09-quality-gates/enforcement-rules.md)).
- Use synthetic or anonymized data for prompts, tests and examples.
- Personal data (including data covered by DPDP or similar regulations) MUST NOT be provided to AI tools without legal approval.
- Logs and transcripts from AI tools are treated with the same classification as their inputs.

## Prompt injection and data leakage

- Treat content retrieved by agents (web pages, tickets, documents, tool outputs) as untrusted input.
- Do not connect agents simultaneously to untrusted content and to sensitive data with write or outbound capability without review.
- TODO: define review checklist for external integrations.

## Incident response

- Report suspected exposure immediately to: TODO.
