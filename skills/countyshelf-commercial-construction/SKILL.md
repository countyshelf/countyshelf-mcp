---
name: countyshelf-commercial-construction
description: Query official US building permits, entity-resolved licensed commercial contractors, PostGIS zoning rules (ADU, FAR, max height, setbacks), commercial county deeds, and scored business events via CountyShelf's hosted Zero-PII MCP server (https://countyshelf.com/mcp). Use when building commercial construction prospecting workflows, researching contractors or parcel histories, checking municipal zoning rules, or automating HubSpot, Slack, Clay, or n8n pipelines.
license: MIT
compatibility: Requires MCP client support for Streamable HTTP (Claude Desktop, Claude Code, Cursor, Windsurf, n8n) and a scoped CountyShelf API key (mcp:read)
metadata:
  author: countyshelf
  version: "1.0.0"
  homepage: "https://countyshelf.com/docs/mcp"
  repository: "https://github.com/countyshelf/countyshelf-mcp"
---

# CountyShelf Commercial Construction & Civic Data Skill

Use this skill whenever the user needs verified US municipal building permits, licensed business contractors, parcel zoning rules, commercial county deeds, or automated B2B commercial construction alerts via CountyShelf's hosted Streamable HTTP MCP server.

## 1. Connect the Hosted MCP Server

CountyShelf runs remotely at `https://countyshelf.com/mcp` (Streamable HTTP JSON-RPC 2.0) — no local Docker container or package installation is needed.

- Obtain a scoped API key (`mcp:read`) at `https://countyshelf.com/app/api-keys/`.
- Never hardcode or echo live API keys in prompts, commits, or logs; use environment variables (`COUNTYSHELF_API_KEY`) or MCP client header secrets.

### Claude Code CLI

```bash
claude mcp add --transport http countyshelf https://countyshelf.com/mcp \
  --header "Authorization: Bearer cs_live_YOUR_API_KEY"
```

### Claude Desktop / Cursor / Windsurf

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

## 2. Tool Selection Guide (11 Read-Only / Scoped Zero-PII Tools)

Choose the narrowest tool for the job and keep `limit` conservative (`5`–`10`, hard cap `25`) to conserve the user's Pay-As-You-Go credits:

| Task | Tool | Key Arguments |
| :--- | :--- | :--- |
| Find commercial, equipment-spec, or pre-issuance permits | `search_permits` | `state`, `city`, `trade_category`, `is_commercial`, `min_valuation_usd`, `equipment_tag`, `recurring_service`, `roof_material`, `procurement_stage`, `spec_match_mode` (`confirmed_permit` \| `contractor_history` \| `either`), `limit` |
| Research a licensed contractor & equipment history | `get_contractor_profile` | `contractor_name` or `contractor_slug` or `contractor_uid`, optional `state`, `city`, `limit` |
| Check zoning rules, FAR, max height, ADU & citations | `get_zoning_rules` | `state`, `city`, `zoning_code` or `district`, or `latitude` + `longitude`, `limit` |
| Pull unified permit + deed parcel timeline | `get_parcel_history` | `apn_parcel_number` or `address`, optional `state`, `city`, `zip`, `limit` |
| Track commercial property transfers / deeds | `search_deeds` | `state`, `county`, `is_commercial`, `min_consideration_usd`, `since_days`, `query`, `limit` |
| Surface grouped commercial buying signals | `search_business_events` | `prompt` (plain English) or `state`, `city`, `event_type`, `vertical`, `min_valuation_usd`, `limit` |
| Manage daily Email / Slack / CRM monitors | `manage_lead_monitor` | `action` (`preview`, `list`, `create`, `evaluate`), `prompt`, `delivery_channel`, `destination_url`, `min_icp_score` |
| Record CRM deal outcomes for ICP scoring | `record_lead_feedback` | `monitor_uid`, `event_key`, `outcome` (`WON`, `QUALIFIED`, `LOST`, `DISMISSED`), `feature_snapshot` |
| Forecast municipal permit approval timelines | `get_approval_benchmarks` | `state`, `city`, `trade_category`, `is_commercial`, `valuation_band`, `limit` |
| Find verifiable arm's-length pre-permit triggers | `search_prepermit_triggers` | `state`, `city`, `county`, `signal_strength_tier`, `trigger_code`, `arms_length_only`, `limit` |
| Track pre-permit Planning Commission, site plans & rezonings | `search_planning_pipeline` | `state`, `city`, `case_type`, `status`, `commercial_subvertical`, `vendor_need`, `min_sqft`, `min_units`, `q`, `limit` |

## 3. Core Multi-Step Playbooks

### A. Commercial Outbound Prospecting (CountyShelf + HubSpot / Clay)
1. Call `search_business_events` with the target metro, vertical (`restaurant`, `medical_office`, `retail`, `office`, `warehouse_industrial`), and `min_valuation_usd` (e.g., `250000`).
2. For each high-score event (`icp_score >= 70`), call `get_contractor_profile` on `primary_contractor_name` to verify active permit volume, trade mix, and business profile.
3. Pass `hubspot_deal_properties` and the concise `brief` into HubSpot MCP, Clay, or CSV export.

### B. Automated Daily Territory Alerts (CountyShelf + Slack)
1. First run `manage_lead_monitor` with `action="preview"` and the user's plain-English ICP prompt to confirm matched commercial events before creating a live monitor.
2. Only after user confirmation, call `manage_lead_monitor` with `action="create"`, `delivery_channel="SLACK"` (or `"EMAIL"` / `"WEBHOOK"`), and `min_icp_score` (default `55`–`75`).
3. Periodically send closed outcomes (`WON`, `QUALIFIED`, `LOST`, `DISMISSED`) through `record_lead_feedback` to sharpen future lead ranking.

### C. Parcel & Zoning Underwriting (CountyShelf + n8n / CRE Analyst)
1. Call `search_deeds` (`is_commercial=true`) or `get_parcel_history` by `apn_parcel_number` / `address` to pull linked permits, Time Machine status transitions, and recent commercial transfers.
2. Call `get_zoning_rules` using `latitude` + `longitude` (or `state` + `city` + `zoning_code`) to retrieve PostGIS district polygons, max height, FAR, setbacks, ADU rules, recent ordinance diffs, and official `citation_section` links.

See `references/mcp-workflows.md` for full JSON-RPC request payloads and multi-MCP examples.

## 4. Mandatory Data Accuracy & Privacy Rules

- **Verify freshness & spec coverage before quoting counts:** Always report `source_last_updated`, `feed_freshness_badge`, and (when filtering equipment specs) `spec_extraction_coverage`. If confirmed permit matches are sparse, re-query with `spec_match_mode="contractor_history"` or `"either"` rather than assuming coverage is small.
- **Cite official zoning sources:** When summarizing `get_zoning_rules`, include the returned `district_code`, `citation_section`, `official_citation_link`, and `source_snippet`. Never invent missing FAR, setback, height, or ADU values when a field is `null`.
- **Zero-PII-by-Design discipline:** CountyShelf strips natural-person homeowner PII and returns commercial job sites, 100-block generalized residential locations, and licensed business contractors only. Never attempt to infer or scrape personal homeowner contact details.
- **Credit stewardship:** Protocol discovery (`initialize`, `ping`, `tools/list`) costs `0` credits. Data-returning `tools/call` requests deduct Pay-As-You-Go credits atomically; avoid speculative broad queries and ask the user before running large multi-city loops.
