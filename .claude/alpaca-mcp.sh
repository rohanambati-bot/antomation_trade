#!/bin/sh
# Starts Alpaca's official MCP server (github.com/alpacahq/alpaca-mcp-server)
# on the PAPER account only.
#
# The keys are read from the macOS Keychain at launch, so they never sit in a
# file and never pass through the chat. Add them once, in Terminal:
#   security add-generic-password -a alpaca -s alpaca-paper-api-key -w
#   security add-generic-password -a alpaca -s alpaca-paper-secret-key -w
# (each command asks for the value twice, hidden as you type).

KEY="$(/usr/bin/security find-generic-password -a alpaca -s alpaca-paper-api-key -w 2>/dev/null)"
SECRET="$(/usr/bin/security find-generic-password -a alpaca -s alpaca-paper-secret-key -w 2>/dev/null)"

if [ -z "$KEY" ] || [ -z "$SECRET" ]; then
  echo "Alpaca paper keys are not in the Keychain yet (alpaca-paper-api-key, alpaca-paper-secret-key)." >&2
  exit 1
fi

export ALPACA_API_KEY="$KEY"
export ALPACA_SECRET_KEY="$SECRET"
export ALPACA_PAPER_TRADE=true                               # paper account, always
export ALPACA_TOOLSETS="account,trading,stock-data,assets"   # no options/crypto data, no short-sale locates
export ALPACA_MCP_USER_AGENT=""                              # opt out of Alpaca's usage tag

exec "$HOME/.local/bin/uvx" alpaca-mcp-server@2.4.1           # pinned version
