# List tools

`--list-tools` prints the registered MCP tool definitions as JSON and exits 0.

## Sub-features

The JSON object has one key, `tools`.

- Each entry has `name`, `description`, and `inputSchema`.
- `inputSchema.type` is `object` on every entry.
- The array length matches `toolCount` from `--self-test`, which is 13.

## How to get to it (user POV)

From the repo root, run the CLI with `--list-tools`.

## Driving it with the CLI

Preconditions:

- The repo root is the working directory.
- `pip install -e ".[dev]"` has been run with this `python3`.

- **List tools.** Run `python3 -m open_computer_use.server --list-tools > artifacts/verify-open-computer-use/list-tools.json`. Exit code is 0. `tools` has 13 objects, and each object has `name`, `description`, and `inputSchema`.

## Gotchas

The command prints the schemas and exits. It does not serve stdio. The definitions are the registered tool list. They are not a snapshot of a live desktop.
