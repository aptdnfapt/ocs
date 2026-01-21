# OPC - OpenCode Session CLI

A simple CLI tool to inspect OpenCode sessions from your local storage.

## Installation

### Install from source

```bash
# Clone and build
git clone <repo-url>
cd oc-session
bun install
bun run build

# Make globally available
ln -sf $(pwd)/dist/opc.js ~/.local/bin/opc

# Verify
opc --help
```

### Install from NPM (after publishing)

```bash
npm install -g @opencodec/opc
# or
bun install -g @opencodec/opc
```

## Usage

List all sessions:

```bash
opc -s list
```

**Output format:** `SESSION_ID [/path/to/dir or global] DATE TITLE`

Example output:
```
431 sessions:

ses_41f5fab26ffeD6K5Xu9JH6uHHI [global] 1/21/2026, 1:36 PM Investigate session storage
ses_420261333ffe5bNNu4X1a4w4If [/home/idc/proj/bit] 1/21/2026, 1:07 PM Reading http server
ses_4232be437ffe360UEC3eOYC1Nw [/home/idc/proj/opencode-dashboard] 1/20/2026, 7:20 PM UI Grid overhaul
```

**⚠️ IMPORTANT: Always use with grep/head!** The list can be very long:

```bash
# Global sessions only
opc -s list | grep "[global]"

# Sessions from a specific directory
opc -s list | grep "/home/idc/proj/bit"

# Search by title
opc -s list | grep -i "dashboard"

# Show first 10 sessions only
opc -s list | head -10
```

### Print full session content

```bash
opc -s <session_id> --print
```

Example:
```bash
opc -s ses_41f5f803bffeYc6BKH9MBNzMzS --print
```

Shows everything in the session:
- All messages (user and assistant)
- All message parts (text, reasoning, tools, etc.)
- Full content for text/reasoning
- **Tool call info WITHOUT full output** (too large)

**⚠️ WARNING: This can print A LOT of content!** Use with caution:

```bash
# Use less to paginate large sessions
opc -s ses_abc123... --print | less

# Show first 100 lines
opc -s ses_abc123... --print | head -100

# Show only tool calls
opc -s ses_abc123... --print | grep "─ tool call ─"

# Show only reasoning
opc -s ses_abc123... --print | grep "─ reasoning ─"

# Show only errors
opc -s ses_abc123... --print | grep -i error
```

### Get help

```bash
opc --help
# or
opc -h
```

## Storage Location

Sessions are read directly from: `~/.local/share/opencode/storage/`

No server needed - just file access.

## Implementation

`opc.ts` is a Bun script that reads JSON files:
- `/session/{projectID|global}/ses_*.json` - Session metadata
- `/message/ses_*/msg_*.json` - Message metadata
- `/part/msg_*/prt_*.json` - Message content
