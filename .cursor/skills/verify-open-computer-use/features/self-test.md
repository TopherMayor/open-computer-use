# Self-test

`--self-test` prints server metadata as JSON and exits. It does not start the stdio loop and it does not touch the desktop.

## Sub-features

The printed object carries six fields.

- `server` is the server name.
- `version` is the package version.
- `toolCount` is the number of tools.
- `tools` lists every tool name.
- `missingHandlers` lists tools with no handler.
- `schemasValid` is true only when every `inputSchema` has type `object`.

Exit 0 means `missingHandlers` is empty and `schemasValid` is true. Exit 1 means a handler is missing or a schema is invalid.

## How to get to it (user POV)

From the repo root, after `pip install -e ".[dev]"`, run the CLI with `--self-test`.

## Driving it with the CLI

Preconditions:

- The repo root is the working directory.
- `pip install -e ".[dev]"` has been run with this `python3`.

- **Run self-test.** Run `python3 -m open_computer_use.server --self-test > artifacts/verify-open-computer-use/self-test.json`. Exit code is 0. The file contains `"schemasValid": true` and `"toolCount": 13`.
- **Read it back.** Run `python3 -c "import json; d=json.load(open('artifacts/verify-open-computer-use/self-test.json')); assert d['schemasValid'] is True and d['toolCount']==13"`. Exit code is 0.

## Gotchas

The process prints JSON and exits. It does not stay open. A non-zero exit means the tool table is inconsistent, even if some JSON still prints. This check does not prove that macOS or Linux X11 desktop control works.
