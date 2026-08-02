#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUTPUT_DIR="${1:-${TMPDIR:-/tmp}/chui-ui-gallery}"
REQUESTED_CUIC="${CUIC_BIN:-cuic}"
if [[ "${REQUESTED_CUIC}" == */* ]]; then
    CUIC="${REQUESTED_CUIC}"
else
    CUIC="$(command -v "${REQUESTED_CUIC}" || true)"
fi

if [[ -z "${CUIC}" && -n "${HOME:-}" && -x "${HOME}/.cjpm/bin/cuic" ]]; then
    CUIC="${HOME}/.cjpm/bin/cuic"
fi

if [[ -z "${CUIC}" || ! -x "${CUIC}" ]]; then
    printf '%s\n' 'cuic is required; install it from the pinned CangHui release described in README.md.' >&2
    exit 1
fi

mkdir -p "${OUTPUT_DIR}"

capture() {
    local preview="$1"
    local section="$2"
    local theme="$3"
    local motion="$4"
    local output="$5"

    "${CUIC}" prnt macos "${PROJECT_ROOT}" --output "${OUTPUT_DIR}/${output}" -- \
        --preview "${preview}" \
        --section "${section}" \
        --theme "${theme}" \
        --motion "${motion}"

    if [[ ! -s "${OUTPUT_DIR}/${output}" ]]; then
        printf 'Gallery capture did not produce %s\n' "${OUTPUT_DIR}/${output}" >&2
        exit 1
    fi
}

capture desktop actions light full actions-desktop.png
capture harmony inputs dark standard inputs-compact.png
capture tablet navigation light standard navigation-tablet.png
capture desktop data light basic data-desktop.png
capture desktop layout light full layout-desktop.png
capture desktop feedback dark standard feedback-desktop.png
capture tablet date-media light basic date-media-tablet.png
capture desktop symbols dark full symbols-desktop.png

printf 'Gallery snapshots written to %s\n' "${OUTPUT_DIR}"
