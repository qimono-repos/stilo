# Set up the Figma MCP server

STILo's colors, atoms and blueprint are also drawn in Figma (see [FIGMA.md](FIGMA.md)). To let an AI coding agent read and draw there, connect it to Figma's **remote MCP server** once, in the workspace or editor you use.

Source: Figma's [Set up the remote server](https://developers.figma.com/docs/figma-mcp-server/remote-server-installation/) (copied 2026-12-29; check the source if something has changed).

- Server URL: `https://mcp.figma.com/mcp` (HTTP transport)
- No Figma desktop app needed. The first time you connect, you sign in with your Figma account in the browser and click **Allow access**.
- Only clients in Figma's MCP catalog can connect (for example Claude Code, VS Code, Cursor, Codex). Others need Figma's waitlist.
- Prefer the **plugin** where a client has one: it brings the server settings *and* Figma's skills (such as `/figma-use`), which agents need to draw reliably.
- Rate limits and access per plan: [Rate limits & access](https://developers.figma.com/docs/figma-mcp-server/rate-limits-access/).

## Quick start: the bootstrap script

From the root of this repository:

```bash
scripts/bootstrap-figma-mcp.sh --check          # what is installed?
scripts/bootstrap-figma-mcp.sh                  # install into Claude Code
scripts/bootstrap-figma-mcp.sh --client all     # Claude Code, Codex CLI and VS Code
```

It does the install commands below for you, and is safe to run again. It cannot sign you in: afterwards, restart your client and sign in to Figma as described for your client below.

## Claude Code (what STILo was built with)

You need Claude Code installed first.

### Recommended: the plugin

```bash
# Install the Figma plugin (server settings + Figma skills)
claude plugin install figma@claude-plugins-official
```

If this fails, your organization may block plugin installs: ask your Claude administrator, or use the manual setup below.

Then sign in:

1. Restart Claude Code if it was running.
2. In Claude Code, type `/plugin` and press Enter.
3. Press → to open the **Installed** tab.
4. Select the **figma** server and press Enter, then Enter again to sign in. A browser opens.
5. Click **Allow access**.
6. Back in Claude Code, type `/plugin` again. The figma server shows as **connected**.

### Manual: the server only (no Figma skills)

```bash
# This project only
claude mcp add --transport http figma https://mcp.figma.com/mcp

# Or for every project on this computer
claude mcp add --scope user --transport http figma https://mcp.figma.com/mcp
```

Then start a new Claude Code session, type `/mcp`, select **figma**, select **Authenticate**, and click **Allow access** in the browser. You should see `Authentication successful. Connected to figma`. Type `/mcp` again to confirm.

## Codex

- **Codex app (recommended):** click **Plugins** (upper left), click **+** next to Figma, click **Install Figma**, then **Allow access**.
- **Codex CLI (no skills):**

```bash
codex mcp add figma --url https://mcp.figma.com/mcp
```

Sign in to Figma and allow access when prompted.

## Cursor

- **Plugin (recommended):** command palette (Cmd/Ctrl + Shift + P) → **Open chat** → enter `/add-plugin figma` → **Add Plugin**. Then Cursor Settings → **Tools & MCP** → **Connect** next to Figma → **Allow access**.
- **Manual:** Cursor Settings → **Tools & MCP** → add a custom MCP server with:

```json
{
  "mcpServers": {
    "figma": {
      "url": "https://mcp.figma.com/mcp"
    }
  }
}
```

Save, then click **Connect** next to Figma to sign in.

## VS Code

- **One click:** open `vscode:mcp/by-name/com.figma.mcp/mcp` and follow the sign-in prompts.
- **Manual:** command palette → **MCP: Open User Configuration** (all projects) or **MCP: Open Workspace Folder Configuration** (this workspace). Put this in `mcp.json`:

```json
{
  "inputs": [],
  "servers": {
    "figma": {
      "url": "https://mcp.figma.com/mcp",
      "type": "http"
    }
  }
}
```

Save, click **Start** above the Figma server name, then **Allow access**. Figma also offers a [plugin for GitHub Copilot](https://awesome-copilot.github.com/plugins/#file=plugins%2Ffigma) for more reliable results.

## Xcode (Xcode 27 beta only)

Xcode → Settings → **Intelligence** → **Plug-ins** → **Add plug-in** → **Add from URL** → `https://github.com/figma/mcp-server-guide` → choose the Figma plug-in → **Sign in…** → allow access.

## Gemini CLI and other clients

- Gemini CLI: see Figma's [Gemini CLI help article](https://help.figma.com/hc/en-us/articles/39889246888855-Gemini-CLI-and-Figma-Set-up-the-MCP-server).
- Any other client: add an MCP server with HTTP transport and URL `https://mcp.figma.com/mcp`, then sign in when prompted.

## Check that it works

Ask your agent to read the STILo canvas:

> Using the Figma MCP, list the sections on Page 1 of https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2

It should find **Blueprint atoms** and **Blueprint base (SVG)**. If it says it has no access, your Figma account needs to be invited to the Qimono Figma team ("QiMono Team").
