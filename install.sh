#!/usr/bin/env bash
set -e

REPO_URL="https://github.com/aptdnfapt/ocs"
TEMP_DIR=$(mktemp -d)
SKILL_NAME="session-review"
GLOBAL_PATH="$HOME/.config/opencode/skills/$SKILL_NAME"
LOCAL_PATH=".opencode/skills/$SKILL_NAME"

echo "=== OCS Installation Script ==="
echo ""

# Clone repo
echo "Cloning repository..."
git clone --quiet "$REPO_URL" "$TEMP_DIR" 2>/dev/null || {
    echo "Error: Failed to clone repository"
    rm -rf "$TEMP_DIR"
    exit 1
}

# Check for --global flag
if [ "$1" = "--global" ]; then
    echo "Installing globally to: $GLOBAL_PATH"
    mkdir -p "$(dirname "$GLOBAL_PATH")"
    rm -rf "$GLOBAL_PATH"
    cp -r "$TEMP_DIR/.opencode/skills/$SKILL_NAME" "$GLOBAL_PATH"
    echo "✓ Global install complete!"
    echo ""
    echo "Usage:"
    echo "  node ocs.ts list | grep \"[global]\"   # List global sessions"
    echo "  node <path-to-repo>/ocs.ts <session_id>   # View session"
else
    echo "Installing locally to: $LOCAL_PATH"
    mkdir -p "$(dirname "$LOCAL_PATH")"
    rm -rf "$LOCAL_PATH"
    cp -r "$TEMP_DIR/.opencode/skills/$SKILL_NAME" "$LOCAL_PATH"
    echo "✓ Local install complete!"
    echo ""
    echo "Usage:"
    echo "  cd <your-project>"
    echo "  node .opencode/skills/$SKILL_NAME/ocs.ts list | grep \"[your-path]\""
    echo "  node .opencode/skills/$SKILL_NAME/ocs.ts <session_id>"
fi

# Cleanup
rm -rf "$TEMP_DIR"

echo ""
echo "For help:"
echo "  node <skill-path>/ocs.ts --help"