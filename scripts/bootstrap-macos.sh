#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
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

"${CUIC}" doctor macos --project "${PROJECT_ROOT}" --verbose
"${CUIC}" build macos "${PROJECT_ROOT}"
