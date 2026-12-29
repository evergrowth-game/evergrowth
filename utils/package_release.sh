#!/usr/bin/env bash
set -euo pipefail

SCRIPT_NAME="$(basename "${0}")"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

usage() {
    local exit_code="${1:-1}"
    echo "Usage: $SCRIPT_NAME <REF> [OUTPUT_PATH]"
    echo "Create a ZIP archive from a Git branch, tag, or commit."
    echo "Default output: $REPO_DIR/evergrowth-<REF>.zip"
    exit "$exit_code"
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
    usage 0
fi

if [ "$#" -gt 2 ]; then
    usage 1
fi

ref="${1:-}"
if [ -z "$ref" ]; then
    echo "Error: A Git ref (branch, tag, or commit) is required." >&2
    usage 1
fi

if ! git -C "$REPO_DIR" rev-parse --verify --quiet "${ref}^{tree}" >/dev/null; then
    echo "Error: Git ref '$ref' not found." >&2
    exit 1
fi

output="${2:-}"
if [ -z "$output" ]; then
    safe_ref="${ref//\//-}"
    output="$REPO_DIR/evergrowth-${safe_ref}.zip"
elif [[ "$output" != /* ]]; then
    output="$PWD/$output"
fi

output_dir="$(dirname "$output")"
if [ ! -d "$output_dir" ]; then
    echo "Error: Output directory '$output_dir' does not exist." >&2
    exit 1
fi

temporary_output="$(mktemp "${output}.tmp.XXXXXX")"
if ! git -C "$REPO_DIR" archive --format=zip --output="$temporary_output" "$ref"; then
    rm -f "$temporary_output"
    exit 1
fi
if ! mv -f "$temporary_output" "$output"; then
    rm -f "$temporary_output"
    exit 1
fi

echo "Created '$output' from '$ref'."
