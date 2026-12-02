---
name: verify-open-computer-use
description: Use when verifying the open-computer-use stdio MCP CLI python3 -m open_computer_use.server after an editable install, before a change, or when the server fails to start.
---

# Verify open-computer-use

Drive the stdio MCP CLI with `python3 -m open_computer_use.server`. macOS and Linux X11 desktop control are a second surface this skill does not drive. The feature map is `features/README.md`.

## Launch

From the repo root, install the package and the test tools, then launch the CLI.

```bash
pip install -e ".[dev]"
python3 -m open_computer_use.server
```

The bare command waits on stdin. Use it only for the initialize drive, with one JSON line piped in. Ready means `python3 -m open_computer_use.server --self-test` exits 0 and prints `schemasValid` true and `toolCount` 13.

## Doctor

Doctor is that same command.

```bash
python3 -m open_computer_use.server --self-test
```

Pass means exit code 0, `schemasValid` true, and `toolCount` 13. Fail means a non-zero exit, or JSON that does not show both of those values.

## Drive

Each drive is its own process. Do not reuse a process across flags.

Self-test.

```bash
python3 -m open_computer_use.server --self-test
```

List tools.

```bash
python3 -m open_computer_use.server --list-tools
```

Version.

```bash
python3 -m open_computer_use.server --version
```

Initialize over stdio. Send one JSON-RPC line and close stdin. Set `OPEN_CU_BACKEND=fake` and unset `DISPLAY` so this process does not open a desktop backend.

```bash
printf '%s\n' '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"verify-open-computer-use","version":"0"}}}' | env -u DISPLAY OPEN_CU_BACKEND=fake python3 -m open_computer_use.server
```

A passing response is one JSON line. `result.protocolVersion` is `2024-11-05`. `result.serverInfo.name` is `open-computer-use`.

## Evidence

Write one file per drive under `artifacts/verify-open-computer-use/`. `.gitignore` ignores `artifacts/`, so these files stay local.

Save `self-test.json`, `list-tools.json`, `version.txt`, and `initialize.json` in that directory. Save each drive's exit code beside its output.

## Cleanup

Kill only a PID this run started. If a drive process is still running after its stdin closes, send that PID SIGTERM, then SIGKILL if it remains. Do not signal any other process.

## Helpers

Create the evidence directory before the first drive.

```bash
mkdir -p artifacts/verify-open-computer-use
```

Save a drive's stdout and exit code with a redirect, then read the exit file and require `0`.

```bash
python3 -m open_computer_use.server --self-test > artifacts/verify-open-computer-use/self-test.json
echo $? > artifacts/verify-open-computer-use/self-test.exit
```

Use that pattern for `--list-tools` and `--version`. For initialize, pipe the JSON-RPC line from Drive into a new process and save stdout to `initialize.json`.
