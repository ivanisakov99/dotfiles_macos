#!/usr/bin/env bash

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Add opencode to the list of processes resurrect will restore
existing_processes="$(tmux show-option -gqv @resurrect-processes 2>/dev/null)"
if [ -z "$existing_processes" ]; then
    tmux set-option -g @resurrect-processes 'opencode'
elif ! echo "$existing_processes" | grep -q '\bopencode\b'; then
    tmux set-option -g @resurrect-processes "$existing_processes opencode"
fi

# Register the restore strategy (file: strategies/opencode_session.sh)
tmux set-option -g @resurrect-strategy-opencode 'session'

# Symlink restore strategy into resurrect's hardcoded strategies directory
RESURRECT_STRATEGIES_DIR="$HOME/.tmux/plugins/tmux-resurrect/strategies"
STRATEGY_SRC="$CURRENT_DIR/scripts/restore_strategy.sh"
STRATEGY_LINK="$RESURRECT_STRATEGIES_DIR/opencode_session.sh"

if [ -d "$RESURRECT_STRATEGIES_DIR" ]; then
    if [ ! -L "$STRATEGY_LINK" ] || [ "$(readlink "$STRATEGY_LINK")" != "$STRATEGY_SRC" ]; then
        ln -sf "$STRATEGY_SRC" "$STRATEGY_LINK"
    fi
fi

# Register post-save-all hook, chaining with any existing hook
existing_hook="$(tmux show-option -gqv @resurrect-hook-post-save-all 2>/dev/null)"
if ! echo "$existing_hook" | grep -q "save_opencode.sh"; then
    if [ -n "$existing_hook" ]; then
        tmux set-option -g @resurrect-hook-post-save-all "$existing_hook && $CURRENT_DIR/scripts/save_opencode.sh"
    else
        tmux set-option -g @resurrect-hook-post-save-all "$CURRENT_DIR/scripts/save_opencode.sh"
    fi
fi
