# Version

`--version` prints the program name and the package version on one line, then exits 0.

## Sub-features

- The line contains the package version from `open_computer_use/__init__.py`.
- For `python3 -m open_computer_use.server`, the line is `server.py` followed by that version.
- The process exits before the stdio loop starts.

## How to get to it (user POV)

From the repo root, run the CLI with `--version`.

## Driving it with the CLI

Preconditions:

- The repo root is the working directory.
- `pip install -e ".[dev]"` has been run with this `python3`.

- **Print the version.** Run `python3 -m open_computer_use.server --version > artifacts/verify-open-computer-use/version.txt`. Exit code is 0. The file is one line. The line is `server.py` followed by `__version__` from `open_computer_use/__init__.py`.

## Gotchas

This flag does not print the JSON self-test object. The program name on the line is the argparse program name. For `python3 -m open_computer_use.server` that name is `server.py`.
