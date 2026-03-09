#!/bin/bash
set -euo pipefail

# Everything Kiro — Project Initializer
# Sets up .kiro/ in the current project directory

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
PROJECT_DIR="${1:-.}"

if [ -d "${PROJECT_DIR}/.kiro" ]; then
    echo "⚠ .kiro/ already exists in ${PROJECT_DIR}"
    echo "  Delete it first if you want to reinitialize:"
    echo "  rm -rf ${PROJECT_DIR}/.kiro"
    exit 1
fi

echo "→ Initializing .kiro/ in ${PROJECT_DIR}..."
cp -r "${REPO_DIR}/project-template/.kiro" "${PROJECT_DIR}/.kiro"

echo ""
echo "✓ Project initialized!"
echo ""
echo "Created:"
echo "  ${PROJECT_DIR}/.kiro/"
echo "  ├── steering/product.md    ← EDIT THIS with your project details"
echo "  ├── hooks/                 ← auto-review + secret blocking"
echo "  ├── agents/                ← add project-specific agents here"
echo "  ├── specs/                 ← Kiro will create specs here"
echo "  └── settings/              ← add MCP servers here"
echo ""
echo "Next: Edit .kiro/steering/product.md with your project info."
echo ""
