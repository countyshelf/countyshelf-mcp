# CountyShelf MCP Workflow & Tool Payload Reference

All tool calls target `POST https://countyshelf.com/mcp` with:

- `Content-Type: application/json`
- `Authorization: Bearer <COUNTYSHELF_API_KEY>` (scoped with `mcp:read`)

Never commit or print live API keys.

---

## 1. Search High-Value Commercial Permits (`search_permits`)

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "method": "tools/call",
  "params": {
    "name": "search_permits",
    "arguments": {
      "state": "TX",
      "city": "austin",
      "trade_category": "hvac",
      "is_commercial": true,
      "min_valuation_usd": 100000,
      "since_days": 30,
      "limit": 10
    }
  }
}
```

## 2. Verify a Licensed Commercial Contractor (`get_contractor_profile`)

```json
{
  "jsonrpc": "2.0",
  "id": 2,
  "method": "tools/call",
  "params": {
    "name": "get_contractor_profile",
    "arguments": {
      "contractor_name": "SK Tech Services",
      "state": "TX",
      "city": "austin",
      "limit": 5
    }
  }
}
```

## 3. Spatial PostGIS Zoning Lookup (`get_zoning_rules`)

Lookup by WGS84 coordinates (preferred when exact site lat/lng is known) or by `state` + `city` + `zoning_code`:

```json
{
  "jsonrpc": "2.0",
  "id": 3,
  "method": "tools/call",
  "params": {
    "name": "get_zoning_rules",
    "arguments": {
      "state": "TX",
      "city": "austin",
      "zoning_code": "CS-MU-V-CO",
      "limit": 5
    }
  }
}
```

## 4. Unified Parcel Timeline (`get_parcel_history`)

Combines municipal permits, longitudinal status events, and linked commercial deeds:

```json
{
  "jsonrpc": "2.0",
  "id": 4,
  "method": "tools/call",
  "params": {
    "name": "get_parcel_history",
    "arguments": {
      "state": "TX",
      "city": "austin",
      "address": "2631 KRAMER LN",
      "limit": 10
    }
  }
}
```

## 5. Grouped Commercial Buying Events (`search_business_events`)

Surface scored commercial build-outs ready for HubSpot, Clay, or Slack outreach:

```json
{
  "jsonrpc": "2.0",
  "id": 5,
  "method": "tools/call",
  "params": {
    "name": "search_business_events",
    "arguments": {
      "prompt": "Watch Austin and Dallas for restaurant and medical office fit-outs over $250k",
      "limit": 10
    }
  }
}
```

## 6. Preview or Create a Daily Slack / Webhook Lead Monitor (`manage_lead_monitor`)

Always preview first (`"action": "preview"`), then create after user confirmation:

```json
{
  "jsonrpc": "2.0",
  "id": 6,
  "method": "tools/call",
  "params": {
    "name": "manage_lead_monitor",
    "arguments": {
      "action": "preview",
      "prompt": "Commercial HVAC and roofing permits over $150k in Miami and Austin",
      "min_icp_score": 65,
      "limit": 5
    }
  }
}
```

## 7. Multi-MCP Prompt Recipes

- **CountyShelf + HubSpot MCP:** *"Use CountyShelf `search_business_events` to find the top 5 commercial tenant build-outs over $250k in Austin, check each primary contractor with `get_contractor_profile`, and draft HubSpot deals from `hubspot_deal_properties` for my approval."*
- **CountyShelf + Slack MCP:** *"Use CountyShelf `search_permits` for commercial solar and electrical permits filed in the last 14 days in Phoenix (`limit=10`), summarize total declared valuation and active contractors, and post a brief to `#commercial-sales`."*
- **CountyShelf + n8n:** Connect an n8n Schedule Trigger to the n8n MCP Client node pointed at `https://countyshelf.com/mcp` (Bearer auth) or poll `GET https://countyshelf.com/api/v1/permits/events/delta` for incremental daily transitions.
