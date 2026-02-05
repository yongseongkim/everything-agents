#!/bin/bash

# Claude Code Configuration Installer
# Creates symlinks from this repository to ~/.claude

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
CLAUDE_DIR="$HOME/.claude"

echo "Claude Code Configuration Installer"
echo "===================================="
echo "Repository: $REPO_DIR"
echo "Target: $CLAUDE_DIR"
echo ""

# Create backup directory
BACKUP_DIR="$CLAUDE_DIR/backup_$(date +%Y%m%d_%H%M%S)"

# Function to backup existing file/directory
backup_if_exists() {
    local target="$1"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        mkdir -p "$BACKUP_DIR"
        echo "  Backing up: $target -> $BACKUP_DIR/"
        mv "$target" "$BACKUP_DIR/"
    elif [ -L "$target" ]; then
        echo "  Removing existing symlink: $target"
        rm "$target"
    fi
}

# Function to create symlink
create_symlink() {
    local source="$1"
    local target="$2"

    if [ ! -e "$source" ]; then
        echo "  Warning: Source does not exist: $source"
        return
    fi

    backup_if_exists "$target"

    echo "  Linking: $source -> $target"
    ln -s "$source" "$target"
}

# Create ~/.claude if it doesn't exist
echo "Creating $CLAUDE_DIR if needed..."
mkdir -p "$CLAUDE_DIR"

# Install agents
echo ""
echo "Installing agents..."
mkdir -p "$CLAUDE_DIR/agents"
for agent in "$REPO_DIR/agents"/*.md; do
    if [ -f "$agent" ]; then
        filename=$(basename "$agent")
        create_symlink "$agent" "$CLAUDE_DIR/agents/$filename"
    fi
done

# Install commands
echo ""
echo "Installing commands..."
mkdir -p "$CLAUDE_DIR/commands"
for cmd in "$REPO_DIR/commands"/*.md; do
    if [ -f "$cmd" ]; then
        filename=$(basename "$cmd")
        create_symlink "$cmd" "$CLAUDE_DIR/commands/$filename"
    fi
done

# Install rules
echo ""
echo "Installing rules..."
mkdir -p "$CLAUDE_DIR/rules"

# Common rules
mkdir -p "$CLAUDE_DIR/rules/common"
for rule in "$REPO_DIR/rules/common"/*.md; do
    if [ -f "$rule" ]; then
        filename=$(basename "$rule")
        create_symlink "$rule" "$CLAUDE_DIR/rules/common/$filename"
    fi
done

# Language-specific rules
for lang in python typescript golang; do
    if [ -d "$REPO_DIR/rules/$lang" ]; then
        mkdir -p "$CLAUDE_DIR/rules/$lang"
        for rule in "$REPO_DIR/rules/$lang"/*.md; do
            if [ -f "$rule" ]; then
                filename=$(basename "$rule")
                create_symlink "$rule" "$CLAUDE_DIR/rules/$lang/$filename"
            fi
        done
    fi
done

# Install hooks (copy, don't symlink - may need local modifications)
echo ""
echo "Installing hooks..."
if [ -f "$REPO_DIR/hooks/hooks.json" ]; then
    if [ -f "$CLAUDE_DIR/hooks.json" ]; then
        echo "  hooks.json already exists - skipping (manual merge recommended)"
    else
        echo "  Copying hooks.json to $CLAUDE_DIR/"
        cp "$REPO_DIR/hooks/hooks.json" "$CLAUDE_DIR/hooks.json"
    fi
fi

# Copy global settings (optional - prompt user)
echo ""
read -p "Install global settings.json? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    if [ -f "$CLAUDE_DIR/settings.json" ]; then
        backup_if_exists "$CLAUDE_DIR/settings.json"
    fi
    echo "  Copying settings.json..."
    cp "$REPO_DIR/global/settings.json" "$CLAUDE_DIR/settings.json"
fi

# Copy MCP server config (optional)
echo ""
read -p "Install claude.json (MCP servers)? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    if [ -f "$CLAUDE_DIR/claude.json" ]; then
        backup_if_exists "$CLAUDE_DIR/claude.json"
    fi
    echo "  Copying claude.json..."
    cp "$REPO_DIR/global/claude.json" "$CLAUDE_DIR/claude.json"
    echo "  Note: Update paths and tokens in $CLAUDE_DIR/claude.json"
fi

# Copy user CLAUDE.md (optional)
echo ""
read -p "Install global user-CLAUDE.md? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    if [ -f "$CLAUDE_DIR/CLAUDE.md" ]; then
        backup_if_exists "$CLAUDE_DIR/CLAUDE.md"
    fi
    echo "  Copying user-CLAUDE.md as CLAUDE.md..."
    cp "$REPO_DIR/global/user-CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
fi

# Summary
echo ""
echo "===================================="
echo "Installation complete!"
echo ""
echo "Installed:"
echo "  - $(ls -1 "$CLAUDE_DIR/agents" 2>/dev/null | wc -l | tr -d ' ') agents"
echo "  - $(ls -1 "$CLAUDE_DIR/commands" 2>/dev/null | wc -l | tr -d ' ') commands"
echo "  - $(find "$CLAUDE_DIR/rules" -name "*.md" 2>/dev/null | wc -l | tr -d ' ') rules"
echo ""
if [ -d "$BACKUP_DIR" ]; then
    echo "Backups saved to: $BACKUP_DIR"
    echo ""
fi
echo "To verify installation:"
echo "  ls -la ~/.claude/"
echo "  ls -la ~/.claude/agents/"
echo "  ls -la ~/.claude/commands/"
echo ""
echo "To uninstall, remove symlinks and restore backups."
