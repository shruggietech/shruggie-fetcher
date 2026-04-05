# Shruggie Fetcher

![Python Version](https://img.shields.io/badge/Python-3.13+-3776ab?style=flat-square&logo=python&logoColor=white)
![License](https://img.shields.io/badge/License-Apache%202.0-orange?style=flat-square)
![Status](https://img.shields.io/badge/Status-Alpha-yellowgreen?style=flat-square)
![Code Style](https://img.shields.io/badge/Code%20Style-Black-000000?style=flat-square)

A **schema-driven data fetching framework** for automated, recurring data collection across multiple endpoints. Shruggie Fetcher provides both a Python library and a CLI tool to define, validate, and execute fetch targets with composable request patterns and runtime conditions.

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Quick Start](#quick-start)
- [Installation](#installation)
- [Usage](#usage)
  - [CLI Examples](#cli-examples)
  - [Python Library](#python-library)
  - [Configuration](#configuration)
- [Architecture](#architecture)
- [Development](#development)
- [Contributing](#contributing)
- [Troubleshooting](#troubleshooting)
- [License](#license)

---

## Overview

Shruggie Fetcher is designed for teams and developers who need to **reliably fetch data from multiple endpoints** on a recurring basis. Rather than writing fetch logic from scratch for each integration, Shruggie Fetcher provides:

- **Schema-driven configuration**: Define fetch targets, request patterns, and runtime conditions in standard JSON/YAML
- **Composable fetch strategies**: Mix-and-match request methods, headers, authentication, and post-processing
- **CLI-first interface**: Run fetches, validate configs, and inspect targets from the command line
- **Python library integration**: Import and use as a Python module in your own applications
- **Cross-platform binaries**: Pre-built executables for Linux and Windows; no Python installation required for end users

Perfect for:
- Monitoring systems and recurring data collection
- ETL pipeline orchestration
- API endpoint integration and testing
- Automated backup and synchronization tasks

---

## Features

✅ **Schema-Driven Configuration**  
Define fetch targets and request patterns in a single JSON/YAML file with built-in schema validation

✅ **Multi-Endpoint Support**  
Configure dozens of fetch targets with individual request patterns, headers, authentication, and timing

✅ **CLI & Library Modes**  
Use as a command-line tool (`shruggie-fetcher fetch`) or import as a Python library (`from shruggie_fetcher import ...`)

✅ **Dry-Run Support**  
Test configurations and fetch logic without making actual HTTP requests

✅ **Composable Patterns**  
Reusable request templates, headers, and post-processors reduce duplication

✅ **Runtime Conditions**  
Define when, how often, and under what conditions fetches should execute

✅ **Cross-Platform Binaries**  
Pre-compiled executables for Linux (x86_64) and Windows 11 (x86_64); run without Python

✅ **Developer-Friendly**  
Clear error messages, dry-run mode, and configuration validation to guide users

---

## Quick Start

### Using the CLI (Pre-built Binary)

```bash
# Download the latest release binary for your OS
# Linux:
wget https://github.com/shruggie-tech/shruggie-fetcher/releases/download/v0.1.0/shruggie-fetcher-linux
chmod +x shruggie-fetcher-linux
./shruggie-fetcher-linux --version

# Windows (PowerShell):
# Download shruggie-fetcher-windows.exe from releases
.\shruggie-fetcher-windows.exe --version

# Show configuration and schema
shruggie-fetcher show schema

# Validate a configuration file
shruggie-fetcher validate my-targets.json

# Execute a fetch with dry-run (no actual requests)
shruggie-fetcher fetch --config my-targets.json --dry-run

# Execute a fetch (real requests)
shruggie-fetcher fetch --config my-targets.json
```

### Using Python

```python
from shruggie_fetcher import core

# Run a fetch operation programmatically
exit_code = core.main(['fetch', '--config', 'targets.json'])
```

---

## Installation

### Option 1: Pre-built Binary (Recommended for End Users)

**Linux:**
```bash
# Download and install
curl -sL https://github.com/shruggie-tech/shruggie-fetcher/releases/download/v0.1.0/shruggie-fetcher-linux -o shruggie-fetcher
chmod +x shruggie-fetcher
sudo mv shruggie-fetcher /usr/local/bin/  # Optional: add to PATH

# Verify
shruggie-fetcher --version
```

**Windows (PowerShell):**
```powershell
# Download from releases page: https://github.com/shruggie-tech/shruggie-fetcher/releases
# Or use curl (PowerShell 7+):
curl -sL -o shruggie-fetcher.exe `
  https://github.com/shruggie-tech/shruggie-fetcher/releases/download/v0.1.0/shruggie-fetcher-windows.exe

# Verify
.\shruggie-fetcher.exe --version
```

### Option 2: Python Package (Developers)

**Requirements:**
- Python 3.13 or higher
- pip or equivalent package manager

```bash
# Clone the repository
git clone https://github.com/shruggie-tech/shruggie-fetcher.git
cd shruggie-fetcher

# Create and activate virtual environment (Recommended)
python3 -m venv .venv
source .venv/bin/activate  # On Windows: .venv\Scripts\activate

# Install in development mode
pip install -e .

# Verify
shruggie-fetcher --version
```

### Option 3: Build from Source

```bash
# Clone and setup development environment
git clone https://github.com/shruggie-tech/shruggie-fetcher.git
cd shruggie-fetcher

# Linux: Run setup script
bash scripts/dev/setup.sh

# Windows (PowerShell): Run setup script
powershell -ExecutionPolicy Bypass -File scripts\dev\setup.ps1

# Build binary for your platform
# Linux:
bash scripts/build/build-linux.sh

# Windows (PowerShell):
powershell -ExecutionPolicy Bypass -File scripts\build\build-windows.ps1

# Binary will be in dist/linux-x86_64/ or dist/windows-x86_64/
```

---

## Usage

### CLI Examples

#### Fetch Data

```bash
# Fetch using default configuration (looks for ./config.json)
shruggie-fetcher fetch

# Fetch using specific configuration file
shruggie-fetcher fetch --config /path/to/targets.json

# Dry-run: Validate configuration without making requests
shruggie-fetcher fetch --config targets.json --dry-run
```

#### Validate Configuration

```bash
# Validate a configuration file against the schema
shruggie-fetcher validate targets.json

# Exit code: 0 (valid), non-zero (invalid)
shruggie-fetcher validate targets.json && echo "Valid!" || echo "Invalid"
```

#### Show Information

```bash
# Show the schema definition
shruggie-fetcher show schema

# Show loaded configuration
shruggie-fetcher show config

# Show configured targets
shruggie-fetcher show targets
```

#### Help and Version

```bash
# Show help
shruggie-fetcher --help

# Show version
shruggie-fetcher --version
```

### Python Library

```python
import shruggie_fetcher
from shruggie_fetcher.core import main

# Version
print(shruggie_fetcher.__version__)  # '0.1.0'

# Run CLI programmatically
exit_code = main(['fetch', '--config', 'targets.json'])

# Future: Use library imports directly
# from shruggie_fetcher import FetchOrchestrator
# orchestrator = FetchOrchestrator('targets.json')
# results = orchestrator.fetch()
```

### Configuration

#### Configuration File Format

Configuration files are JSON or YAML following the [**Shruggie Fetcher Target Schema**](shruggie-fetcher.schema.json) (v1).

**Example `targets.json`:**

```json
{
  "$schema": "https://schemas.shruggie.tech/data/shruggie-fetcher.schema.json",
  "schema_version": "1.0.0",
  "generated_by": "manual",
  "targets": [
    {
      "id": "example-api",
      "name": "Example API Data Feed",
      "endpoint": "https://api.example.com/data",
      "method": "GET",
      "headers": {
        "User-Agent": "Shruggie-Fetcher/0.1.0",
        "Accept": "application/json"
      },
      "authentication": {
        "type": "bearer",
        "token": "${API_KEY}"
      },
      "schedule": {
        "interval": "1h",
        "retry_on_failure": 3,
        "timeout_seconds": 30
      }
    }
  ]
}
```

For the complete schema definition, see [shruggie-fetcher.schema.json](shruggie-fetcher.schema.json).

---

## Architecture

### Project Structure

```
shruggie-fetcher/
├── shruggie_fetcher/          # Main Python package
│   ├── __init__.py            # Package initialization and version
│   ├── __main__.py            # CLI entry point (python -m shruggie_fetcher)
│   └── core.py                # Core fetch logic and CLI interface
├── scripts/                    # Developer and contributor scripts
│   ├── dev/                   # Development setup
│   │   ├── setup.sh           # Linux/macOS setup (venv + dependencies)
│   │   └── setup.ps1          # Windows setup (PowerShell)
│   ├── build/                 # Build automation
│   │   ├── build-linux.sh     # Linux binary build
│   │   └── build-windows.ps1  # Windows binary build
│   └── test/                  # Testing and linting
│       ├── run-tests.sh       # Run pytest suite
│       ├── run-tests.ps1      # Windows test runner
│       ├── lint.sh            # Run flake8 and pylint
│       └── lint.ps1           # Windows linter
├── pyproject.toml             # Python package metadata and dependencies
├── setup.cfg                  # Setuptools configuration
├── pyinstaller-spec.spec      # PyInstaller build specification
├── build-config.ini           # Build configuration
├── requirements.txt           # Production dependencies
├── requirements-dev.txt       # Development dependencies
├── shruggie-fetcher.schema.json  # Fetch target configuration schema (v1)
└── README.md                  # This file
```

### Core Components

- **`shruggie_fetcher.core`**: Orchestrates fetch operations, handles CLI commands, manages configuration loading and validation
- **Build System**: PyInstaller converts Python module into standalone executables for easy distribution
- **Configuration Engine**: Validates JSON/YAML configs against the schema before execution
- **CLI Interface**: Provides user-friendly commands for fetch, validate, and show operations

---

## Development

### Prerequisites

- **Python 3.13+**
- **pip** (with setuptools and wheel)
- **Git**

### Setup Development Environment

All scripts use Python virtual environments (venv) to isolate dependencies. The setup scripts will automatically create and activate the venv.

**Linux / macOS:**
```bash
bash scripts/dev/setup.sh
```

**Windows (PowerShell):**
```powershell
powershell -ExecutionPolicy Bypass -File scripts\dev\setup.ps1
```

This will:
1. Create a `.venv` directory with a fresh Python 3.13 environment
2. Install the package in editable mode (`pip install -e .`)
3. Install development dependencies (pytest, pylint, flake8, black, mypy, pyinstaller)

The virtual environment will **remain active** in that terminal session. To deactivate, run `deactivate`.

### Running Tests

```bash
# Linux / macOS
bash scripts/test/run-tests.sh

# Windows (PowerShell)
powershell -ExecutionPolicy Bypass -File scripts\test\run-tests.ps1

# Run specific test file
bash scripts/test/run-tests.sh tests/test_core.py
```

Tests use **pytest**. Test files should be placed in a `tests/` directory at project root.

### Linting

```bash
# Linux / macOS
bash scripts/test/lint.sh

# Windows (PowerShell)
powershell -ExecutionPolicy Bypass -File scripts\test\lint.ps1

# Lint specific module
bash scripts/test/lint.sh shruggie_fetcher/core.py
```

Linting runs **flake8** (style) and **pylint** (quality). Configuration is in `pyproject.toml` and `setup.cfg`.

### Building Binaries

**Linux:**
```bash
bash scripts/build/build-linux.sh

# Clean build directory first:
bash scripts/build/build-linux.sh --clean
```

**Windows (PowerShell):**
```powershell
powershell -ExecutionPolicy Bypass -File scripts\build\build-windows.ps1

# Clean build directory first:
powershell -ExecutionPolicy Bypass -File scripts\build\build-windows.ps1 -Clean
```

Binaries will be generated in `dist/linux-x86_64/` or `dist/windows-x86_64/`. All build scripts automatically:
1. Create/activate the venv
2. Install build dependencies (PyInstaller, setuptools, wheel)
3. Compile the binary using the PyInstaller spec file

### Code Style

This project uses:
- **Black**: Code formatter (line length: 88 characters)
- **isort**: Import organizer
- **pylint**: Code quality checker
- **mypy**: Type checker (optional, not enforced by default)

Format code before committing:
```bash
# Requires venv activated
black shruggie_fetcher/ scripts/
isort shruggie_fetcher/
```

Running linters (flake8 + pylint) catches style and quality issues:
```bash
bash scripts/test/lint.sh  # or .ps1 on Windows
```

---

## Contributing

We welcome contributions! Please follow these guidelines:

### Getting Started

1. **Fork** the repository on GitHub
2. **Clone** your fork locally:
   ```bash
   git clone https://github.com/YOUR-USERNAME/shruggie-fetcher.git
   cd shruggie-fetcher
   ```
3. **Create a feature branch**:
   ```bash
   git checkout -b feature/your-feature-name
   ```
4. **Set up your development environment** (see [Development](#development) section above)

### Making Changes

1. **Write code** following the style guide (Black, isort, pylint)
2. **Add tests** for new functionality in `tests/` directory
3. **Run tests and linters** to validate your changes:
   ```bash
   bash scripts/test/run-tests.sh
   bash scripts/test/lint.sh
   ```
4. **Commit with clear messages**:
   ```bash
   git commit -m "feat: add new fetch target validation"
   git commit -m "fix: resolve venv activation issue on Windows"
   ```

### Submitting Changes

1. **Push** to your fork:
   ```bash
   git push origin feature/your-feature-name
   ```
2. **Open a Pull Request** on GitHub with:
   - Clear description of changes
   - Link to related issues (if any)
   - Reference to test coverage
3. **Address review feedback** promptly

### Commit Message Style

- **feat**: New feature (e.g., `feat: add retry logic to fetch operations`)
- **fix**: Bug fix (e.g., `fix: resolve venv path on Windows`)
- **docs**: Documentation (e.g., `docs: update README with configuration examples`)
- **test**: Tests (e.g., `test: add validation tests for schema`)
- **refactor**: Code restructuring (e.g., `refactor: extract fetch logic into separate module`)
- **chore**: Build, CI, or tooling (e.g., `chore: update build-windows.ps1`)

---

## Troubleshooting

### Installation Issues

#### "Python 3.13 not found"

**Solution**: Install Python 3.13 or later
- **macOS** (Homebrew): `brew install python@3.13`
- **Windows**: Download from [python.org](https://www.python.org/downloads/)
- **Linux**: Use your distribution's package manager (apt, yum, etc.)

Verify installation:
```bash
python3 --version  # Should print Python 3.13.x or higher
```

#### "ModuleNotFoundError: No module named 'shruggie_fetcher'"

**Solution**: Ensure you're in the correct directory and venv is activated
```bash
# Verify you're in the project root (where pyproject.toml is)
ls pyproject.toml

# Activate venv
source .venv/bin/activate  # Linux/macOS
# or
.venv\Scripts\activate  # Windows Command Prompt
# or
. .venv\Scripts\Activate.ps1  # Windows PowerShell

# Reinstall in development mode
pip install -e .
```

### Script Execution Issues

#### "Permission denied: scripts/dev/setup.sh" (Linux/macOS)

**Solution**: Make scripts executable
```bash
chmod +x scripts/dev/setup.sh
chmod +x scripts/build/build-linux.sh
chmod +x scripts/test/run-tests.sh
chmod +x scripts/test/lint.sh
```

#### "File cannot be loaded because running scripts is disabled" (Windows PowerShell)

**Solution**: Use the execution policy bypass flag
```powershell
# Run script with bypass:
powershell -ExecutionPolicy Bypass -File scripts\dev\setup.ps1

# Or set policy for current user (permanent):
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Build Issues

#### "PyInstaller not found"

**Solution**: Install build dependencies via setup script
```bash
bash scripts/dev/setup.sh  # Linux/macOS
# or
powershell -ExecutionPolicy Bypass -File scripts\dev\setup.ps1  # Windows
```

If already in venv, manually install:
```bash
pip install pyinstaller
```

#### "Build directory not empty" or corruption errors

**Solution**: Clean build artifacts
```bash
bash scripts/build/build-linux.sh --clean  # Linux
# or
powershell -ExecutionPolicy Bypass -File scripts\build\build-windows.ps1 -Clean  # Windows
```

### Runtime Issues

#### "Configuration file not found"

**Solution**: Ensure config file exists and path is correct
```bash
# Check current directory
ls -la targets.json  # or dir targets.json on Windows

# Use absolute path
shruggie-fetcher fetch --config /full/path/to/targets.json
```

#### "Schema validation failed"

**Solution**: Validate configuration and compare to schema
```bash
# Validate configuration
shruggie-fetcher validate targets.json

# Show schema
shruggie-fetcher show schema | less  # or more on Windows
```

### venv Issues

#### "venv not activating properly"

**Solution**: Recreate the virtual environment
```bash
# Remove old venv
rm -rf .venv  # Linux/macOS
rmdir /s .venv  # Windows

# Rerun setup script
bash scripts/dev/setup.sh  # Linux/macOS
# or
powershell -ExecutionPolicy Bypass -File scripts\dev\setup.ps1  # Windows
```

#### "Which Python is being used?" (venv verification)

**Solution**: Check active interpreter
```bash
which python  # Linux/macOS
# Should print: /path/to/.venv/bin/python

# Windows Command Prompt:
where python
# Should print: ...\\.venv\\Scripts\\python.exe

# Windows PowerShell:
Get-Command python
```

---

## License

Shruggie Fetcher is licensed under the **Apache License 2.0**. See [LICENSE](LICENSE) for full text.

### License Summary

You are free to:
- ✅ Use commercially
- ✅ Modify and distribute
- ✅ Use privately

You must:
- ⚠️ Include the license and copyright notice
- ⚠️ Document significant changes

You cannot:
- ❌ Hold the author liable
- ❌ Use trademark rights

For details, see the full [Apache 2.0 License Text](LICENSE).

---

## Contact & Support

- **Issues & Feature Requests**: [GitHub Issues](https://github.com/shruggie-tech/shruggie-fetcher/issues)
- **Discussions**: [GitHub Discussions](https://github.com/shruggie-tech/shruggie-fetcher/discussions)
- **Security**: Report vulnerabilities to [security@shruggie.tech](mailto:security@shruggie.tech)

---

**Happy fetching! 🤷‍♂️**
