#!/usr/bin/env bash
# Updates .mcp.json with all MCP servers for this project.
# Fill in the placeholder values marked with TODO before running.

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MCP_FILE="$SCRIPT_DIR/.mcp.json"

cat > "$MCP_FILE" << 'EOF'
{
  "mcpServers": {
    "youtube-transcript": {
      "command": "npx",
      "args": [
        "mcp-remote",
        "https://youtube-transcript-mcp.ergut.workers.dev/sse"
      ]
    },
    "youtube-transcript-local": {
      "command": "npx",
      "args": [
        "-y",
        "@sinco-lab/mcp-youtube-transcript"
      ]
    },
    "youtube-summarizer": {
      "command": "npx",
      "args": [
        "-y",
        "nabid-pf-youtube-video-summarizer-mcp"
      ]
    },
    "github": {
      "type": "http",
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": {
        "Authorization": "Bearer TODO_GITHUB_TOKEN"
      }
    },
    "n8n": {
      "type": "http",
      "url": "TODO_N8N_MCP_URL",
      "headers": {
        "Authorization": "Bearer TODO_N8N_TOKEN"
      }
    },
    "wordpress": {
      "type": "http",
      "url": "TODO_WORDPRESS_MCP_URL",
      "headers": {
        "Authorization": "Bearer TODO_WORDPRESS_TOKEN"
      }
    },
    "gamma": {
      "type": "http",
      "url": "TODO_GAMMA_MCP_URL",
      "headers": {
        "Authorization": "Bearer TODO_GAMMA_TOKEN"
      }
    },
    "gmail": {
      "type": "http",
      "url": "TODO_GMAIL_MCP_URL",
      "headers": {
        "Authorization": "Bearer TODO_GMAIL_TOKEN"
      }
    }
  }
}
EOF

echo "Written to $MCP_FILE"
echo ""
echo "TODOs remaining — replace these placeholder values:"
grep -n "TODO" "$MCP_FILE"
