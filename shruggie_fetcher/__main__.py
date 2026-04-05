"""
CLI entry point for Shruggie Fetcher.

This module enables running shruggie_fetcher as a command-line tool via:
  python -m shruggie_fetcher [options]
"""

import sys
from shruggie_fetcher.core import main


if __name__ == "__main__":
    sys.exit(main())
