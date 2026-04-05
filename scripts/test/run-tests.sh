#!/bin/bash
# Test runner script for pytest
# Usage: bash scripts/test/run-tests.sh [pytest args...]

set -e

echo "=== Running Tests ==="
echo ""

# Get script directory and project root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

# Source venv init helper
source "$SCRIPT_DIR/../_venv-init.sh"

cd "$PROJECT_ROOT"

# Run pytest with any passed arguments
pytest -v "${@:-.}"

echo ""
echo "=== Tests Complete ==="
