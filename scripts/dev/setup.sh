#!/bin/bash
# Developer setup script: Initialize venv and install dev dependencies
# Usage: bash scripts/dev/setup.sh

set -e

echo "=== Shruggie Fetcher Developer Setup (Linux/macOS) ==="
echo ""

# Get script directory and project root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

# Source venv init helper
source "$SCRIPT_DIR/../_venv-init.sh"

echo ""
echo "Installing project in development mode..."
cd "$PROJECT_ROOT"
pip install -e . > /dev/null
echo "  ✓ Project installed in editable mode"

echo ""
echo "Installing dev dependencies..."
pip install -e ".[dev]" > /dev/null
echo "  ✓ Dev dependencies installed (pytest, pylint, flake8, etc.)"

echo ""
echo "Installing build dependencies..."
pip install -e ".[build]" > /dev/null
echo "  ✓ Build dependencies installed (PyInstaller, etc.)"

echo ""
echo "=== Setup Complete ==="
echo ""
echo "Your virtual environment is active. To deactivate, run: deactivate"
echo "To rebuild, activate venv and run: pip install -e .[dev,build]"
echo ""
echo "Available commands:"
echo "  • bash scripts/build/build-linux.sh    - Build Linux binary"
echo "  • bash scripts/test/run-tests.sh       - Run tests"
echo "  • bash scripts/test/lint.sh            - Run linters"
