# Security Policy

## Reporting a Vulnerability or PII Concern

CountyShelf operates under a **Zero-PII-by-Design** architecture backed by a **24-hour takedown SLA** for any inadvertent personal information anomaly.

- **Security & Privacy Contact:** `security@countyshelf.com`
- **Security Posture & Disclosures:** https://countyshelf.com/legal/security/
- **Privacy Policy:** https://countyshelf.com/legal/privacy/
- **RFC 9116 `security.txt`:** https://countyshelf.com/.well-known/security.txt

Please **do not** open public GitHub issues for security vulnerabilities, API key leaks, or PII takedown requests. Email `security@countyshelf.com` directly with:

1. Affected endpoint, MCP tool name, or record identifier (`permit_uid`, `contractor_uid`, `deed_uid`).
2. Minimal reproduction steps (never include real API keys or customer credentials).

We acknowledge reports promptly and act on valid PII takedown notices within 24 hours.

## API Key & Credential Hygiene

- Scope keys strictly to what your client needs (e.g. `mcp:read` for MCP clients).
- Pass keys via `Authorization: Bearer <token>` headers or environment variables (`COUNTYSHELF_API_KEY`); never commit live `cs_live_*` tokens to git repositories or prompts.
- Rotate or revoke keys immediately at https://countyshelf.com/app/api-keys/.
