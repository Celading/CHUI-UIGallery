#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
"${PROJECT_ROOT}/vendor/CangHui/scripts/bootstrap-macos.sh"
