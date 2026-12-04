#!/usr/bin/env bash

# post-save-all hook: rewrites `:opencode` entries in the resurrect save file
# to `:opencode -s <SESSION_ID>` using the opencode SQLite database.

OPENCODE_DB="$HOME/.local/share/opencode/opencode-stable.db"

# Resolve resurrect directory (tmux option may contain ~)
RESURRECT_DIR="$(tmux show-option -gqv @resurrect-dir 2>/dev/null)"
RESURRECT_DIR="${RESURRECT_DIR:-$HOME/.tmux/resurrect}"
RESURRECT_DIR="${RESURRECT_DIR/#\~/$HOME}"

# `last` is a relative symlink - resolve it without needing GNU readlink -f
SAVE_FILE="$RESURRECT_DIR/$(readlink "$RESURRECT_DIR/last" 2>/dev/null)"

[ ! -f "$SAVE_FILE" ] && exit 0
[ ! -f "$OPENCODE_DB" ]  && exit 0

TMP_FILE="$(mktemp)"
changed=0

while IFS= read -r line; do
    # Only process pane lines
    if [[ "$line" =~ ^pane$'\t' ]]; then
        IFS=$'\t' read -ra fields <<< "$line"

        full_command="${fields[-1]}"  # :FULL_COMMAND is always the last field

        # Match `:opencode` or `:opencode /some/path` but NOT already `:opencode -s ...`
        if [[ "$full_command" =~ ^:opencode ]] && [[ ! "$full_command" =~ ^:opencode[[:space:]]+-s ]]; then

            # Find the :DIR field - first field starting with `:/'
            pane_dir=""
            for field in "${fields[@]}"; do
                if [[ "$field" =~ ^:\/ ]]; then
                    pane_dir="${field:1}"  # strip leading : sentinel
                    break
                fi
            done

            if [ -n "$pane_dir" ]; then
                escaped_dir="${pane_dir//\'/\'\'}"
                session_id="$(sqlite3 "$OPENCODE_DB" \
                    "SELECT id FROM session
                     WHERE directory = '${escaped_dir}'
                       AND time_archived IS NULL
                     ORDER BY time_updated DESC
                     LIMIT 1;" 2>/dev/null)"
                if [ -n "$session_id" ]; then
                    fields[-1]=":opencode -s ${session_id}"
                    line="$(IFS=$'\t'; echo "${fields[*]}")"
                    changed=1
                fi
            fi
        fi
    fi

    echo "$line"
done < "$SAVE_FILE" > "$TMP_FILE"

if [ "$changed" -eq 1 ]; then
    mv "$TMP_FILE" "$SAVE_FILE"
else
    rm "$TMP_FILE"
fi
