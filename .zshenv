# Disable Pi's optional installation telemetry for every shell invocation.
export PI_TELEMETRY=0
export PI_WEB_TOOLS_EXA_ENDPOINT="https://mcp.exa.ai/mcp"

# Local, untracked overrides (secrets such as the Exa API key)
[ -f "$HOME/.zshenv.local" ] && source "$HOME/.zshenv.local"
