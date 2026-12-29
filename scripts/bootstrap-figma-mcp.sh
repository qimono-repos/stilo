#!/usr/bin/env bash
# Bootstrap the Figma MCP server for STILo work.
#
# Installs Figma's remote MCP server (https://mcp.figma.com/mcp). By default
# only into Claude Code, as the Figma plugin (which also brings Figma's skills).
# Codex CLI and VS Code only when asked with --client.
# Safe to run again: a client that already has Figma is left alone.
#
# Usage:
#   scripts/bootstrap-figma-mcp.sh                     # Claude Code
#   scripts/bootstrap-figma-mcp.sh --client codex      # or: vscode, all
#   scripts/bootstrap-figma-mcp.sh --check [--client …] # only report
#
# An agent can run this script. It cannot do the last step for you: signing in
# to Figma opens a browser where a person clicks "Allow access". See
# FIGMA-MCP-SETUP.md for the steps per client.

set -euo pipefail

FIGMA_URL="https://mcp.figma.com/mcp"
PLUGIN="figma@claude-plugins-official"
MARKETPLACE_REPO="anthropics/claude-plugins-official"
CHECK_ONLY=0
CLIENT="claude"
while (( $# )); do
  case "$1" in
    --check) CHECK_ONLY=1 ;;
    --client) CLIENT="${2:?--client needs claude, codex, vscode or all}"; shift ;;
    -h|--help) sed -n '2,17p' "$0"; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 64 ;;
  esac
  shift
done
want() { [[ "$CLIENT" == "all" || "$CLIENT" == "$1" ]]; }

found_client=0
needs_signin=()
problems=()

say() { printf '%s\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }

# ---- Claude Code -----------------------------------------------------------
if want claude && have claude; then
  found_client=1
  say "Claude Code: $(claude --version 2>/dev/null | head -1)"
  plugins_json="$(claude plugin list --json 2>/dev/null || echo '[]')"
  state="$(printf '%s' "$plugins_json" | python3 -c '
import json, sys
try:
    items = json.load(sys.stdin)
except Exception:
    items = []
p = next((i for i in items if i.get("id") == sys.argv[1]), None)
print("missing" if p is None else ("enabled" if p.get("enabled") else "disabled"))
' "$PLUGIN")"
  # The plain MCP server (manual setup) also counts as installed.
  mcp_present=0
  claude mcp get figma >/dev/null 2>&1 && mcp_present=1

  case "$state" in
    enabled)
      say "  ✔ Figma plugin installed and enabled ($PLUGIN)" ;;
    disabled)
      if (( CHECK_ONLY )); then
        say "  ✘ Figma plugin installed but disabled"; problems+=("Claude Code: plugin disabled")
      else
        say "  → enabling the Figma plugin"
        claude plugin enable "$PLUGIN"
        needs_signin+=("Claude Code")
      fi ;;
    missing)
      if (( mcp_present )); then
        say "  ✔ Figma MCP server configured manually (no Figma skills; the plugin is preferred)"
      elif (( CHECK_ONLY )); then
        say "  ✘ Figma plugin not installed"; problems+=("Claude Code: not installed")
      else
        if ! claude plugin marketplace list 2>/dev/null | grep -q "claude-plugins-official"; then
          say "  → adding the claude-plugins-official marketplace"
          # GitHub shorthand clones over SSH; fall back to HTTPS without SSH keys.
          claude plugin marketplace add "$MARKETPLACE_REPO" \
            || claude plugin marketplace add "https://github.com/$MARKETPLACE_REPO.git"
        fi
        say "  → installing the Figma plugin (user scope)"
        if claude plugin install "$PLUGIN" --scope user; then
          needs_signin+=("Claude Code")
        else
          say "  ! plugin install failed (your organization may block plugins);"
          say "    falling back to the plain MCP server (without Figma skills)"
          claude mcp add --scope user --transport http figma "$FIGMA_URL"
          needs_signin+=("Claude Code (manual server)")
        fi
      fi ;;
  esac
fi

# ---- Codex CLI -------------------------------------------------------------
if want codex && have codex; then
  found_client=1
  say "Codex CLI found"
  if codex mcp list 2>/dev/null | grep -qi "figma"; then
    say "  ✔ Figma MCP server configured"
  elif (( CHECK_ONLY )); then
    say "  ✘ Figma MCP server not configured"; problems+=("Codex: not installed")
  else
    say "  → adding the Figma MCP server"
    codex mcp add figma --url "$FIGMA_URL"
    needs_signin+=("Codex")
  fi
fi

# ---- VS Code ---------------------------------------------------------------
if want vscode && have code; then
  found_client=1
  say "VS Code found"
  vscode_mcp="$HOME/Library/Application Support/Code/User/mcp.json"      # macOS
  [[ -f "$vscode_mcp" ]] || vscode_mcp="$HOME/.config/Code/User/mcp.json"  # Linux
  if [[ -f "$vscode_mcp" ]] && grep -q "mcp.figma.com" "$vscode_mcp"; then
    say "  ✔ Figma MCP server in $vscode_mcp"
  elif (( CHECK_ONLY )); then
    say "  ✘ Figma MCP server not in the VS Code user profile"; problems+=("VS Code: not installed")
  else
    say "  → adding the Figma MCP server to the VS Code user profile"
    code --add-mcp "{\"name\":\"figma\",\"type\":\"http\",\"url\":\"$FIGMA_URL\"}"
    needs_signin+=("VS Code")
  fi
fi

# ---- Summary ---------------------------------------------------------------
say ""
if (( ! found_client )); then
  say "Client not found for --client $CLIENT (looked for: claude, codex, code)."
  say "Install one, or set up your client by hand: FIGMA-MCP-SETUP.md"
  exit 2
fi

if (( ${#problems[@]} )); then
  say "Not ready: ${problems[*]}"
  say "Run without --check to install."
  exit 1
fi

if (( ${#needs_signin[@]} )); then
  say "Installed in: ${needs_signin[*]}"
  say ""
  say "A PERSON must now finish two steps (an agent cannot click 'Allow access'):"
  say "  1. Restart the client, so it loads the Figma tools."
  say "  2. Sign in to Figma:"
  say "     - Claude Code: type /plugin → Installed tab → figma → Enter → Allow access"
  say "       (manual server: type /mcp → figma → Authenticate → Allow access)"
  say "     - Codex: follow the sign-in prompt"
  say "     - VS Code: open mcp.json → click Start above 'figma' → Allow access"
  say "Then check with the prompt at the end of FIGMA-MCP-SETUP.md."
  exit 0
fi

say "Figma MCP is installed. If your agent still has no Figma tools, sign in"
say "(Claude Code: /plugin → Installed → figma) and restart the session."
