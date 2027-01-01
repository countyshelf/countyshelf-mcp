# Contributing to CountyShelf MCP & Agent Skill

Thank you for helping improve the CountyShelf hosted MCP documentation, examples, and Agent Skill (`skills/countyshelf-commercial-construction/SKILL.md`).

## Ways to Contribute

- **Bug reports & doc fixes:** Open a GitHub issue describing the MCP client (Claude Desktop, Claude Code, Cursor, Windsurf, n8n), tool name, and unexpected behavior.
- **Workflow recipes & examples:** Submit a pull request adding clean, reproducible multi-MCP workflow examples (e.g. HubSpot, Slack, Clay, n8n) under `examples/` or `skills/countyshelf-commercial-construction/references/`.
- **Agent Skill improvements:** Keep `SKILL.md` concise and compliant with the open Agent Skills specification (valid YAML frontmatter, `name` matching the folder name, clear trigger description).

## Pull Request Checklist

1. **Zero secrets or tokens:** Never include live API keys, Bearer tokens, or private webhook URLs. Always use placeholders such as `cs_live_YOUR_API_KEY` or `$COUNTYSHELF_API_KEY`.
2. **Zero homeowner PII:** All sample payloads and prompts must reference commercial sites, 100-block generalized residential addresses, and verified business entities only.
3. **Verify Skill discovery:** Confirm `npx skills add countyshelf/countyshelf-mcp --list` parses cleanly if modifying `skills/`.
4. **License:** All contributions are licensed under the [MIT License](./LICENSE).
