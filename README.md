# CountyShelf Hosted MCP Server & US Civic Data API Quickstart

[![Website](https://img.shields.io/badge/Website-countyshelf.com-2563eb)](https://countyshelf.com)
[![MCP Docs](https://img.shields.io/badge/MCP%20Docs-Streamable%20HTTP-059669)](https://countyshelf.com/docs/mcp)
[![Zero-PII](https://img.shields.io/badge/Privacy-Zero%20Homeowner%20PII-0f172a)](https://countyshelf.com/legal/privacy/)

Connect **Claude Desktop**, **Cursor**, **Claude Code**, **Windsurf**, and custom AI agents directly to **[CountyShelf](https://countyshelf.com)** — official US municipal building permits, licensed business contractors, structured zoning rules, commercial county deeds, and parcel timelines over **Streamable HTTP (JSON-RPC 2.0)**.

- **Hosted Remote MCP Endpoint:** `https://countyshelf.com/mcp`
- **REST API v1 Base URL:** `https://countyshelf.com/api/v1`
- **Developer Portal & Credit Calculator:** [countyshelf.com/docs/mcp](https://countyshelf.com/docs/mcp)
- **Live Data Coverage & Official Sources:** [countyshelf.com/legal/data-sources/](https://countyshelf.com/legal/data-sources/)
- **Automation Blueprints (n8n & Make.com):** [countyshelf.com/templates/](https://countyshelf.com/templates/)

---

## Why CountyShelf?

- **Official Municipal & State Public Records:** Direct ingestion from US municipal building departments, county recorders, GIS zoning portals, and state contractor licensing boards.
- **Zero Homeowner PII by Design:** Natural-person homeowner names, personal contact info, and probate/residential owner records are automatically stripped. Only verified commercial & licensed business entities are returned.
- **Hosted Streamable HTTP MCP:** Zero local installs or Docker containers required — authenticate with a scoped Bearer API key (`mcp:read`).
- **Simple Pay-As-You-Go Usage:** Free signup credits included; Pay-As-You-Go credits never expire.

---

## Quick Setup (1 Minute)

1. Create a free account at [countyshelf.com](https://countyshelf.com) and generate a scoped API key (`mcp:read`) at [countyshelf.com/app/api-keys/](https://countyshelf.com/app/api-keys/) (or use the 1-click **Send / Export Data → AI / MCP** drawer inside any workspace).
2. Add the hosted remote server to your MCP client:

### Claude Desktop / Cursor / Generic MCP Config

```json
{
  "mcpServers": {
    "countyshelf": {
      "url": "https://countyshelf.com/mcp",
      "headers": {
        "Authorization": "Bearer cs_live_YOUR_API_KEY"
      }
    }
  }
}
```

### Claude Code CLI

```bash
claude mcp add --transport http countyshelf https://countyshelf.com/mcp \
  --header "Authorization: Bearer cs_live_YOUR_API_KEY"
```

### Install as an Agent Skill (`SKILL.md`)

Install the ready-to-use **[`countyshelf-commercial-construction` Agent Skill](./skills/countyshelf-commercial-construction/SKILL.md)** in Claude Code, Cursor, Codex, or any Agent Skills-compatible coding assistant:

```bash
npx skills add countyshelf/countyshelf-mcp
```

The skill teaches AI agents how to query permits, verify licensed commercial contractors, cite PostGIS zoning rules, enforce Zero-PII guardrails, and chain CountyShelf with HubSpot, Slack, Clay, and n8n workflows. See the [Construction & Real Estate AI Agent MCP Guide](https://countyshelf.com/guides/construction-real-estate-ai-agent-mcp/).

---

## Available MCP Tools (11 Tools)

| Tool | Description |
| :--- | :--- |
| `search_permits` | Search Zero-PII US municipal building permits by state, city, ZIP, trade, valuation, status, equipment tags (`rooftop_rtu`, `tpo_roof`, `type1_kitchen_hood`, `switchgear_400a_plus`), recurring-service triggers (`hood_cleaning_quarterly`, `fire_sprinkler_nfpa25`), procurement stage (`pre_issuance_early`), and match mode (`confirmed_permit` vs `contractor_history`). |
| `get_contractor_profile` | Look up a verified licensed business contractor profile, historical equipment rollup & spec coverage, trade specializations, active permit volume, and recent public permits. |
| `get_zoning_rules` | Retrieve municipal zoning district rules (max height, FAR, setbacks, lot coverage, ADU status), official ordinance citation links, and source snippets. |
| `get_parcel_history` | Pull 3-vertical parcel intelligence combining building permits, Time Machine status events, and commercial county deeds by APN or address. |
| `search_deeds` | Search US county commercial deeds and corporate property transfers by state, county, transfer type, consideration range, APN, or entity name. |
| `search_business_events` | Group raw commercial permits into scored B2B buying events (New Tenant Move-In, Change of Use, Commercial Expansion, New Signage) using natural language or structured filters. |
| `manage_lead_monitor` | List, preview, create, or evaluate plain-English AI Lead Monitors delivering daily scored alerts to Email, Slack, or HubSpot/CRM webhooks. |
| `record_lead_feedback` | Record CRM deal outcomes (`WON`, `QUALIFIED`, `LOST`, `DISMISSED`) on a Lead Monitor to refine future ICP scoring. |
| `get_approval_benchmarks` | Retrieve Time-Machine municipal permit approval timelines (`p25`/`p50`/`p75`/`p90` days), calibrated forecasts, 90-day stall rates, and revision transition rates by city, trade, and valuation band. |
| `search_prepermit_triggers` | Search arm's-length-scrubbed commercial deed transfers and pre-issuance early-filing signals with explicit public-record evidence bullets (zero black-box ML scores). |
| `search_planning_pipeline` | Search Zero-PII municipal pre-permit Planning Commission dockets, rezonings, site development plans, BPDA Article 80 / SF Pipeline / NYC ZAP entitlements, and commercial zoning hearings 6–18 months before building permit issuance. |

---

## cURL Quickstart

### 1. MCP JSON-RPC Discovery (`tools/list` — 0 credits)

```bash
curl -sS -X POST https://countyshelf.com/mcp \
  -H "Authorization: Bearer $COUNTYSHELF_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "tools/list",
    "params": {}
  }'
```

### 2. MCP Tool Call (`search_permits`)

```bash
curl -sS -X POST https://countyshelf.com/mcp \
  -H "Authorization: Bearer $COUNTYSHELF_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "jsonrpc": "2.0",
    "id": 2,
    "method": "tools/call",
    "params": {
      "name": "search_permits",
      "arguments": {
        "state": "TX",
        "city": "austin",
        "is_commercial": true,
        "min_valuation_usd": 100000,
        "limit": 5
      }
    }
  }'
```

### 3. REST API v1 — Search Commercial Building Permits

```bash
curl -sS \
  -H "Authorization: Bearer $COUNTYSHELF_API_KEY" \
  "https://countyshelf.com/api/v1/permits/search?state=TX&city=austin&is_commercial=true&valuation_min=100000&limit=10"
```

### 4. REST API v1 — Incremental 24h Permit Delta Feed

```bash
curl -sS \
  -H "Authorization: Bearer $COUNTYSHELF_API_KEY" \
  "https://countyshelf.com/api/v1/permits/events/delta?state=TX&limit=25"
```

See [examples/curl-quickstart.sh](./examples/curl-quickstart.sh) for a runnable script.

---

## Official MCP Registry Metadata

This repository hosts the official [server.json](./server.json) manifest registered under `com.countyshelf/mcp` in the [Official Model Context Protocol Registry](https://registry.modelcontextprotocol.io).

## Links & Support

- **Platform:** [https://countyshelf.com](https://countyshelf.com)
- **Live Free Preview:** [https://countyshelf.com/preview/](https://countyshelf.com/preview/)
- **MCP Developer Portal:** [https://countyshelf.com/docs/mcp](https://countyshelf.com/docs/mcp)
- **Support:** [support@countyshelf.com](mailto:support@countyshelf.com)

## License

MIT License — see [LICENSE](./LICENSE).
