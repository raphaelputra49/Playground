#!/usr/bin/env bash
# Launches an app and a program. Edit the CONFIG section to change what runs.
set -euo pipefail

# ---------- CONFIG (edit these) ----------
# The app to open (e.g. "firefox", "code", "/usr/bin/gimp").
APP="firefox"
APP_ARGS=()                      # e.g. APP_ARGS=("https://example.com")

# The program to run (e.g. "python3", "./my-tool").
PROGRAM="python3"
PROGRAM_ARGS=("--version")       # e.g. PROGRAM_ARGS=("script.py" "--flag")

# "yes" runs both at the same time; "no" waits for the app to exit first.
RUN_IN_PARALLEL="yes"
# ---------- END CONFIG ----------

run() {
    local name="$1"; shift
    if ! command -v "$1" >/dev/null 2>&1; then
        echo "launch.sh: $name '$1' not found" >&2
        return 1
    fi
    echo "launch.sh: starting $name: $*"
    "$@"
}

if [[ "$RUN_IN_PARALLEL" == "yes" ]]; then
    run "app" "$APP" "${APP_ARGS[@]}" &
    app_pid=$!
    run "program" "$PROGRAM" "${PROGRAM_ARGS[@]}"
    wait "$app_pid"
else
    run "app" "$APP" "${APP_ARGS[@]}"
    run "program" "$PROGRAM" "${PROGRAM_ARGS[@]}"
fi
