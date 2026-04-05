"""
Core module for Shruggie Fetcher.

Provides the main application logic, fetch orchestration, and CLI interface.
"""

import argparse
import sys
from typing import Optional


def main(args: Optional[list] = None) -> int:
    """
    Main entry point for the Shruggie Fetcher CLI application.

    Args:
        args: Command-line arguments. If None, uses sys.argv[1:].

    Returns:
        Exit code (0 for success, non-zero for failure).
    """
    parser = argparse.ArgumentParser(
        prog="shruggie-fetcher",
        description="Automated data collection framework for recurring fetch targets.",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  shruggie-fetcher --config config.json fetch
  shruggie-fetcher --version
        """,
    )

    parser.add_argument(
        "--version",
        action="version",
        version="%(prog)s 0.1.0",
    )

    parser.add_argument(
        "-c", "--config",
        type=str,
        help="Path to the fetch targets configuration file (JSON/YAML)",
    )

    subparsers = parser.add_subparsers(dest="command", help="Available commands")

    # Fetch command
    fetch_parser = subparsers.add_parser(
        "fetch",
        help="Execute fetch operations against configured targets"
    )
    fetch_parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Perform a dry run without making actual requests"
    )

    # Validate command
    validate_parser = subparsers.add_parser(
        "validate",
        help="Validate configuration against schema"
    )
    validate_parser.add_argument(
        "config_file",
        nargs="?",
        help="Configuration file to validate"
    )

    # Show command
    show_parser = subparsers.add_parser(
        "show",
        help="Show configuration or schema information"
    )
    show_parser.add_argument(
        "item",
        choices=["config", "schema", "targets"],
        help="What to show"
    )

    if args is None:
        args = sys.argv[1:]

    parsed_args = parser.parse_args(args)

    # Handle commands
    if parsed_args.command == "fetch":
        return handle_fetch(parsed_args)
    elif parsed_args.command == "validate":
        return handle_validate(parsed_args)
    elif parsed_args.command == "show":
        return handle_show(parsed_args)
    elif parsed_args.command is None:
        parser.print_help()
        return 0
    else:
        parser.print_help()
        return 1


def handle_fetch(args) -> int:
    """Handle the 'fetch' command."""
    print("Fetch command executed (not yet implemented)")
    if args.dry_run:
        print("  [dry-run mode]")
    return 0


def handle_validate(args) -> int:
    """Handle the 'validate' command."""
    print("Validate command executed (not yet implemented)")
    return 0


def handle_show(args) -> int:
    """Handle the 'show' command."""
    print(f"Show {args.item} (not yet implemented)")
    return 0
