#!/usr/bin/env bash

# Restore strategy for opencode sessions.
# Called by tmux-resurrect as: restore_strategy.sh <FULL_COMMAND> <DIRECTORY>
#
# Outputs the command to send to the pane on restore.

ORIGINAL_COMMAND="$1"
DIRECTORY="$2"
OPENCODE_DB="$HOME/.local/share/opencode/opencode-stable.db"

_extract_session_id() {
    echo "$1" | grep -oE 'ses_[A-Za-z0-9]+'
}

_session_exists() {
    local id="$1"
    [ -z "$id" ] && return 1
    [ ! -f "$OPENCODE_DB" ] && return 1
    local result
    result="$(sqlite3 "$OPENCODE_DB" \
        "SELECT id FROM session
         WHERE id = '${id}'
           AND time_archived IS NULL
         LIMIT 1;" 2>/dev/null)"
    [ -n "$result" ]
}

_latest_session_for_dir() {
    local dir="$1"
    [ ! -f "$OPENCODE_DB" ] && return
    local escaped_dir="${dir//\'/\'\'}"
    sqlite3 "$OPENCODE_DB" \
        "SELECT id FROM session
         WHERE directory = '${escaped_dir}'
           AND time_archived IS NULL
         ORDER BY time_updated DESC
         LIMIT 1;" 2>/dev/null
}

main() {
    # Case 1: save hook embedded a session ID - verify it still exists
    local session_id
    session_id="$(_extract_session_id "$ORIGINAL_COMMAND")"
    if [ -n "$session_id" ]; then
        if _session_exists "$session_id"; then
            echo "$ORIGINAL_COMMAND"
            return
        fi
        # Session was deleted or archived - fall through
    fi
    # Case 2: no valid session ID - find the most recent session for this directory
    local latest_id
    latest_id="$(_latest_session_for_dir "$DIRECTORY")"
    if [ -n "$latest_id" ]; then
        echo "opencode -s $latest_id"
        return
    fi
    # Case 3: no sessions found at all - start fresh
    echo "opencode"
}

main
