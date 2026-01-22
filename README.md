# OCS - OpenCode Session Review Skill

An OpenCode skill with a built-in CLI script for investigating OpenCode sessions.

## Purpose

Use this skill to:

- **Validate large session loops** - Review what happened in long-running sessions (e.g., Ralph iteration loops)
- **Investigate issues** - Check what went wrong in failed sessions
- **Understand agent behavior** - See reasoning, tool calls, and file changes
- **Audit work** - Review session history without running the OpenCode server

## Installation

### Global Install (recommended)

Installs the skill globally so all projects can use it:

```bash
curl -sSL https://raw.githubusercontent.com/aptdnfapt/ocs/main/install.sh | bash -s -- --global
```

### Local Install (project-specific)

Installs the skill in your current directory:

```bash
curl -sSL https://raw.githubusercontent.com/aptdnfapt/ocs/main/install.sh | bash
```

## Usage

```bash
# List sessions (always filter!)
node ocs.ts list | grep "/path/to/project"

# View session in compact mode
node ocs.ts <session_id>

# View full session (includes reasoning)
node ocs.ts <session_id> --full

# Drill into specific message
node ocs.ts <session_id> --msg <message_id>
```

## Load in OpenCode

The skill is in `.opencode/skills/session-review/`. OpenCode agents can load it:

```bash
skill({ name: "session-review" })
```

Then use the script directly:

```bash
bun ocs.ts list | grep "ralph"
bun ocs.ts <session_id>
```

## Use Cases

- **Ralph validation** - Check Ralph session loops for errors
- **Debug failed sessions** - See reasoning and tool outputs
- **Review agent work** - Understand what the agent did and why
- **Audit changes** - Track file edits and bash commands

## Requirements

- Node.js 18+ or Bun

## No Build Required

Just Node.js (or Bun) and the script:

```bash
node ocs.ts --help
```