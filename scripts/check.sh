#!/usr/bin/env sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT_DIR"

python3 -m open_computer_use.server --self-test
python3 -m open_computer_use.server --list-tools >/dev/null
env -u DISPLAY OPEN_CU_BACKEND=fake python3 -m pytest tests -q --tb=line
