#!/usr/bin/env bash
set -euo pipefail
if (( $# > 1 )) || [[ "${1:-}" == "--help" ]]; then
    echo "Usage: $0 [OUTPUT_DIRECTORY] (default: build)"
    if (( $# > 1 )); then exit 2; fi
    exit 0
fi
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
TOOLS="${KANNOVA_TOOLS:-$ROOT/.k39a-tools}"
export PYTHONDONTWRITEBYTECODE=1
python3 "$ROOT/tools/bootstrap-toolchain.py" --android "$TOOLS"
python3 "$ROOT/tools/fetch-extensions.py"
exec python3 -u "$ROOT/tools/edition/package_edition.py" "$TOOLS" "${1:-build}"
