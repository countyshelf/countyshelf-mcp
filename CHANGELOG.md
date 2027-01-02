# Changelog

All notable changes to the CountyShelf MCP quickstart, registry manifest (`server.json`), and Agent Skill (`SKILL.md`) are documented in this file.

## [1.1.0] - 2027-01-02

### Added
- Documented the 11th live MCP tool: `search_planning_pipeline` (Zero-PII municipal pre-permit Planning Commission dockets, rezonings, site development plans, BPDA Article 80 / SF Pipeline / NYC ZAP entitlements, and commercial zoning hearings 6–18 months before building permit issuance).

## [1.0.0] - 2027-01-01

### Added
- Official Streamable HTTP MCP registry manifest (`server.json`) registered under `com.countyshelf/mcp` targeting `https://countyshelf.com/mcp`.
- Documentation and quickstart for all 10 live MCP tools:
  - `search_permits` (including commercial equipment tags, recurring-service triggers, pre-issuance procurement stage, `confirmed_permit` vs. `contractor_history` match modes, and honest extraction coverage)
  - `get_contractor_profile` (with historical commercial equipment rollups & spec coverage)
  - `get_zoning_rules` (PostGIS district rules, official ordinance citation links, source snippets, and recent ordinance diffs)
  - `get_parcel_history`
  - `search_deeds`
  - `search_business_events`
  - `manage_lead_monitor`
  - `record_lead_feedback`
  - `get_approval_benchmarks` (Time-Machine approval-velocity percentiles and calibrated forecasts)
  - `search_prepermit_triggers` (arm's-length-scrubbed commercial deed & early-filing triggers with explicit evidence bullets)
- Ready-to-install Agent Skill (`skills/countyshelf-commercial-construction/SKILL.md` + `references/mcp-workflows.md`) compatible with `npx skills add countyshelf/countyshelf-mcp`.
- Runnable cURL quickstart (`examples/curl-quickstart.sh`), `SECURITY.md`, and `CONTRIBUTING.md`.
