#!/usr/bin/env sh
# Register the Crisp DesignGrab MCP server with Claude Code, then activate your license key.
set -e
SERVER_PATH="${1:-$HOME/Downloads/crisp-designgrab-1.0.0/mcp/server.mjs}"

claude mcp add crisp-designgrab -- node "$SERVER_PATH"
node "$SERVER_PATH" --status
# Activate once per device with the key on your Polar receipt:
#   node "$SERVER_PATH" --activate CDGR-XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX
