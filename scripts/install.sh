#!/bin/bash
set -euo pipefail

# Everything Kiro — Install Script
# Installs global steering rules and agents to ~/.kiro/

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
KIRO_HOME="${HOME}/.kiro"

echo "╔══════════════════════════════════════╗"
echo "║     Everything Kiro — Installer      ║"
echo "╚══════════════════════════════════════╝"
echo ""

# 1. Create ~/.kiro structure
echo "→ Creating ~/.kiro directories..."
mkdir -p "${KIRO_HOME}/steering"
mkdir -p "${KIRO_HOME}/agents"
mkdir -p "${KIRO_HOME}/settings"

# 2. Copy global steering rules
echo "→ Installing global steering rules..."
cp "${REPO_DIR}/global/steering/"*.md "${KIRO_HOME}/steering/"
echo "  ✓ $(ls "${REPO_DIR}/global/steering/"*.md | wc -l | tr -d ' ') steering files installed"

# 3. Copy global agents
echo "→ Installing global agents..."
cp "${REPO_DIR}/global/agents/"*.md "${KIRO_HOME}/agents/"
echo "  ✓ $(ls "${REPO_DIR}/global/agents/"*.md | wc -l | tr -d ' ') agents installed"

echo ""
echo "╔══════════════════════════════════════╗"
echo "║         Installation Complete        ║"
echo "╚══════════════════════════════════════╝"
echo ""
echo "Installed to: ${KIRO_HOME}/"
echo ""
echo "What's active now:"
echo "  • Global steering rules (coding style, security, testing, etc.)"
echo "  • Language rules (Python, TypeScript, Go, Java — auto-activate per file type)"
echo "  • Agents: code-reviewer, security-reviewer, architect, planner, tdd-guide, python-reviewer"
echo ""
echo "Next steps:"
echo "  1. Open any project in Kiro — global rules apply automatically"
echo "  2. For per-project config, copy the template:"
echo "     cp -r ${REPO_DIR}/project-template/.kiro /path/to/your/project/"
echo "  3. Edit .kiro/steering/product.md with your project details"
echo ""
