#!/usr/bin/env bash
set -euo pipefail

# Claude Session Memory Kit — Installer
# Installs skills globally and optionally sets up templates in a project directory.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"

echo "Claude Session Memory Kit — Installer"
echo "======================================"
echo ""

# --- Step 1: Install skills globally ---
echo "Step 1: Installing skills to $SKILLS_DIR"

mkdir -p "$SKILLS_DIR/session-start"
mkdir -p "$SKILLS_DIR/update-progress"

cp "$SCRIPT_DIR/skills/session-start/SKILL.md" "$SKILLS_DIR/session-start/SKILL.md"
cp "$SCRIPT_DIR/skills/update-progress/SKILL.md" "$SKILLS_DIR/update-progress/SKILL.md"

echo "  Installed: /session-start"
echo "  Installed: /update-progress"
echo ""

# --- Step 2: Optionally set up templates in a project ---
if [ "${1:-}" != "" ]; then
    PROJECT_DIR="$1"
else
    echo "Step 2: Set up memory files in a project"
    echo ""
    read -rp "Project directory (leave empty to skip): " PROJECT_DIR
fi

if [ -n "$PROJECT_DIR" ]; then
    # Expand ~ if present
    PROJECT_DIR="${PROJECT_DIR/#\~/$HOME}"

    if [ ! -d "$PROJECT_DIR" ]; then
        echo "Error: Directory '$PROJECT_DIR' does not exist."
        exit 1
    fi

    # Check for existing files
    EXISTING=()
    [ -f "$PROJECT_DIR/STATUS.md" ] && EXISTING+=("STATUS.md")
    [ -f "$PROJECT_DIR/docs/DECISIONS.md" ] && EXISTING+=("docs/DECISIONS.md")
    [ -f "$PROJECT_DIR/docs/LEARNINGS.md" ] && EXISTING+=("docs/LEARNINGS.md")

    if [ ${#EXISTING[@]} -gt 0 ]; then
        echo ""
        echo "Warning: The following files already exist:"
        for f in "${EXISTING[@]}"; do
            echo "  - $PROJECT_DIR/$f"
        done
        read -rp "Overwrite? (y/N): " OVERWRITE
        if [[ ! "$OVERWRITE" =~ ^[Yy]$ ]]; then
            echo "Skipping template setup. Skills are still installed."
            echo ""
            echo "Done."
            exit 0
        fi
    fi

    mkdir -p "$PROJECT_DIR/docs"

    cp "$SCRIPT_DIR/templates/STATUS.md" "$PROJECT_DIR/STATUS.md"
    cp "$SCRIPT_DIR/templates/docs/DECISIONS.md" "$PROJECT_DIR/docs/DECISIONS.md"
    cp "$SCRIPT_DIR/templates/docs/LEARNINGS.md" "$PROJECT_DIR/docs/LEARNINGS.md"

    echo "  Created: $PROJECT_DIR/STATUS.md"
    echo "  Created: $PROJECT_DIR/docs/DECISIONS.md"
    echo "  Created: $PROJECT_DIR/docs/LEARNINGS.md"
    echo ""

    # Offer to copy CLAUDE.md template
    if [ -f "$PROJECT_DIR/CLAUDE.md" ]; then
        echo "Tip: Add the memory system section to your existing CLAUDE.md."
        echo "  See: templates/CLAUDE-SNIPPET.md for a ready-to-paste snippet."
    else
        read -rp "Create CLAUDE.md from template? (Y/n): " CREATE_CLAUDE
        if [[ ! "$CREATE_CLAUDE" =~ ^[Nn]$ ]]; then
            cp "$SCRIPT_DIR/CLAUDE.md" "$PROJECT_DIR/CLAUDE.md"
            echo "  Created: $PROJECT_DIR/CLAUDE.md"
            echo "  Edit it to fill in your project details."
        else
            echo "Tip: Create a CLAUDE.md in your project root."
            echo "  Full template: CLAUDE.md (in this kit)"
            echo "  Memory snippet only: templates/CLAUDE-SNIPPET.md"
        fi
    fi
else
    echo "Skipping template setup. Skills are installed globally."
fi

echo ""
echo "Done. Start a Claude Code session and run /session-start to begin."
