# Claude on the Go — Project Memory

## MCP Configuration

### How MCPs work in Claude Code web sessions
- `/mcp` command is **not available** in remote/web sessions (local CLI only)
- MCP servers are configured via `.mcp.json` in the repo root (committed to git)
- Platform-level MCPs (GitHub, WordPress, Gamma, Gmail, n8n) are injected by the claude.ai platform — they don't come from `.mcp.json`
- Deferred tools: MCP tool schemas are not loaded into context upfront; use `ToolSearch("select:<tool-name>")` to load schemas before calling them
- User-level config (`~/.claude.json`) and local config only apply in local CLI sessions, not web

### Active MCP servers in this session (platform-injected)
| Server | Tools prefix | Status |
|--------|-------------|--------|
| GitHub | `mcp__github__*` | Connected |
| WordPress + fetch/search | `mcp__5339db9f__*` | Connected |
| Gamma (AI presentations) | `mcp__b9fa2e26__*` | Connected |
| Gmail | `mcp__dd14b671__*` | Connected |
| n8n | `mcp__3c5481f8__*` | Requires auth |
| Auth server | `mcp__2d766635__*` | Requires auth |
| YouTube transcript (local) | `mcp__youtube-transcript-local__*` | In `.mcp.json` |
| YouTube transcript (remote) | `youtube-transcript` | In `.mcp.json` |
| YouTube summarizer | `youtube-summarizer` | In `.mcp.json` |

### To add/authenticate n8n and auth server
These require OAuth — cannot be done in a web session.
Run `claude mcp` or `/mcp` in a **local interactive CLI session** to authenticate.
Or configure via **claude.ai → Settings → Integrations**.

## Scripts

### `update-mcp.sh` / `update-mcp.ps1`
Rewrites `.mcp.json` with all known MCP servers.
Platform-level servers (n8n, WordPress, Gamma, Gmail) have `TODO` placeholders — fill in URLs and tokens before running.
GitHub token: create at github.com → Settings → Developer settings → Personal access tokens.

## Development Branch

Active branch: `claude/mcp-6GqsM`
Push target: `origin/claude/mcp-6GqsM`

## Stop Hook

A stop hook at `~/.claude/stop-hook-git-check.sh` checks for untracked files and prompts to commit.
Always commit new files before ending a session.
