#!/usr/bin/env bash

normalize_timeout_seconds() {
    local raw="$1"
    case "$raw" in
        *s) printf '%s' "${raw%s}" ;;
        *) printf '%s' "$raw" ;;
    esac
}

run_with_timeout() {
    local seconds
    seconds=$(normalize_timeout_seconds "$1")
    shift

    if ! command -v "$1" >/dev/null 2>&1; then
        printf 'Command not found: %s\n' "$1" >&2
        return 127
    fi

    if command -v timeout >/dev/null 2>&1; then
        timeout "$seconds" "$@"
        return $?
    fi

    if command -v gtimeout >/dev/null 2>&1; then
        gtimeout "$seconds" "$@"
        return $?
    fi

    if command -v python3 >/dev/null 2>&1; then
        python3 - "$seconds" "$@" <<'PY'
import os
import signal
import subprocess
import sys

seconds = int(sys.argv[1])
command = sys.argv[2:]

try:
    completed = subprocess.run(command, check=False, timeout=seconds)
    sys.exit(completed.returncode)
except subprocess.TimeoutExpired:
    sys.exit(124)
PY
        return $?
    fi

    perl -e 'alarm shift; exec @ARGV' "$seconds" "$@"
}
