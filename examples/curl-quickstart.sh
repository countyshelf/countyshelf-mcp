#!/usr/bin/env bash
# CountyShelf MCP & REST API v1 Quickstart
# Usage:
#   export COUNTYSHELF_API_KEY="cs_live_..."
#   ./examples/curl-quickstart.sh

set -euo pipefail

if [ -z "${COUNTYSHELF_API_KEY:-}" ]; then
  echo "Set COUNTYSHELF_API_KEY first (get one at https://countyshelf.com/app/api-keys/)" >&2
  exit 1
fi

echo "==> 1. Listing available MCP tools (0 credits)..."
curl -sS -X POST "https://countyshelf.com/mcp" \
  -H "Authorization: Bearer ${COUNTYSHELF_API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}' | head -c 600
echo ""
echo ""

echo "==> 2. Searching Austin commercial permits >= \$100k via REST API v1..."
curl -sS \
  -H "Authorization: Bearer ${COUNTYSHELF_API_KEY}" \
  "https://countyshelf.com/api/v1/permits/search?state=TX&city=austin&is_commercial=true&valuation_min=100000&limit=5" | head -c 800
echo ""
