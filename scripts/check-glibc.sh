#!/usr/bin/env bash
# Fail if a binary needs a newer glibc than allowed.
#
# Usage: check-glibc.sh <binary> [max-version]
#
# The default matches docker/Dockerfile.cross (Ubuntu 20.04, glibc 2.31); the
# runtime images (debian:bookworm) ship 2.36.
set -euo pipefail

BIN="${1:?usage: check-glibc.sh <binary> [max-version]}"
MAX="${2:-2.31}"

# Version names are plain strings in the ELF, so this works for any target
# architecture without a matching objdump.
NEED="$({ grep -aoE 'GLIBC_2\.[0-9]+' "$BIN" || true; } | sed 's/^GLIBC_//' | sort -uV | tail -n 1)"

if [[ -z "$NEED" ]]; then
    echo "ERROR: no GLIBC version found in ${BIN}" >&2
    exit 1
fi
if [[ "$(printf '%s\n' "$NEED" "$MAX" | sort -V | tail -n 1)" != "$MAX" ]]; then
    echo "ERROR: ${BIN} requires glibc ${NEED}, maximum allowed is ${MAX}" >&2
    exit 1
fi
echo "${BIN}: requires glibc ${NEED} (max ${MAX})"
