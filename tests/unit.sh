#!/usr/bin/env bash
set -euo pipefail
exe=$(realpath "$1")
shift
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
"$exe" "$@"
