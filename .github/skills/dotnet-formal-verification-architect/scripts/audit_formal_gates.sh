#!/usr/bin/env bash
set -euo pipefail
dir=$(cd "$(dirname "$0")" && pwd)
exec python3 "$dir/analyze_dotnet_boundaries.py" --audit --formal-root "${1:-formal}" --source-root "${2:-src}"
