#!/usr/bin/env bash
# Sourced by the scripts that write intermediate files.
#
# Without OUT_DIR, each run gets a private directory, so that two runs at the same
# time cannot overwrite each other. Only a directory made here is removed on exit.
# OUT_DIR is exported, so the scripts that the caller runs write to the same one.
if [[ -z "${OUT_DIR:-}" ]]; then
  OUT_DIR="$(mktemp -d "${TMPDIR:-/tmp}/keisen-check.XXXXXX")"
  trap 'rm -rf "${OUT_DIR}"' EXIT
fi
mkdir -p "${OUT_DIR}"
export OUT_DIR
