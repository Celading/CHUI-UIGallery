#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUTPUT_DIR="${1:-${TMPDIR:-/tmp}/chui-ui-gallery}"

mkdir -p "${OUTPUT_DIR}"

capture() {
    local preview="$1"
    local section="$2"
    local theme="$3"
    local motion="$4"
    local output="$5"

    cd "${PROJECT_ROOT}"
    cjpm run -- \
        --preview "${preview}" \
        --section "${section}" \
        --theme "${theme}" \
        --motion "${motion}" \
        --snapshot "${OUTPUT_DIR}/${output}"

    if [[ ! -s "${OUTPUT_DIR}/${output}" ]]; then
        printf 'Gallery capture did not produce %s\n' "${OUTPUT_DIR}/${output}" >&2
        exit 1
    fi
}

capture desktop navigation light full navigation-desktop.bmp
capture desktop selection light full selection-desktop.bmp
capture harmony navigation dark standard navigation-compact.bmp

printf 'Gallery snapshots written to %s\n' "${OUTPUT_DIR}"
