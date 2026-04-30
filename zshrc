#zmodload zsh/zprof # Start profiling

# Set Variables

# Syntax highlighting for man pages using bat
export MANPAGER="sh -c 'sed -u -e \"s/\\x1B\[[0-9;]*m//g; s/.\\x08//g\" | bat -l man -p'"
export HOMEBREW_CASK_OPTS="--no-quarantine"
export NULLCMD=bat

source "$DOTFILES_DIR"/anyshrc

# TODO: Investigate why it's slowing down shells so much, and improve if possible
#export NVM_DIR="$HOME/.nvm"
#[ -s "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" ] && \. "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" # This loads nvm
#[ -s "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm" ] && \. "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm" # This loads nvm bash_completion

# Change ZSH Options
setopt ALWAYS_TO_END           # Push that cursor on completions.
setopt AUTO_NAME_DIRS          # Change directories to variable names
setopt AUTO_PUSHD              # Push directories on every cd
setopt NO_BEEP                 # Self explanatory

setopt EXTENDED_HISTORY        # Store time in history
setopt HIST_EXPIRE_DUPS_FIRST  # Unique events are more useful to me
setopt HIST_VERIFY             # Make those history commands nice
setopt INC_APPEND_HISTORY      # Immediately insert history into history file

unsetopt SHARE_HISTORY         # Do not share history between active shells

HISTSIZE=16000                 # Spots for duplicates/uniques
SAVEHIST=15000                 # Unique events guaranteed
HISTFILE="$HOME/.history"
setopt histignoredups          # Ignore duplicates of the previous event

# Create Aliases
alias ls='ls -F --color=auto'
alias ll='ls -laFh --color=auto'
alias bbd="brew bundle dump --force --describe --global --no-vscode"
alias trail='<<<${(F)path}'
alias ftrail='<<<${(F)fpath}'
alias vim='nvim'

# Customise Prompt(s)
## Override ZSH_THEME to other themes (e.g. vcs_info, default, etc.)
ZSH_THEME='vcs_info'
source "$DOTFILES_DIR/zsh.d/themes/$ZSH_THEME.zsh"

if [[ -n "$ENABLE_VCS_INFO" ]]; then
    source "$DOTFILES_DIR/zsh.d/vcs_info.zsh"
fi

# Add Locations to $path Array
typeset -U path
export path=(
    "$HOME/.local/bin"
    "$HOME/.nix-profile/bin"
    "${path[@]}"
)

typeset -U fpath
export fpath=(
    "/Applications/Ghostty.app/Contents/Resources/zsh/site-functions"
    "$HOMEBREW_PREFIX/share/zsh/site-functions"
    "$HOMEBREW_PREFIX/share/zsh-completions"
    "${fpath[@]}"
)

# Write Handy Functions
function mkcd() {
    mkdir -p "$@" && cd "$_" || return 1
}

autoload zmv
alias 'zcp=noglob zmv -W -C'
alias 'zln=noglob zmv -W -L'
alias 'zmv=noglob zmv -W -M'

source "$HOME/.nix-profile/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
source "$HOME"/.iterm2_shell_integration.zsh

# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)

######################### Completion #################################
# These are some (mostly) sane defaults, if you want your own settings, I
# recommend using `compinstall` to choose them. See 'man zshcompsys' for more
# info about this stuff.

# The following lines were added by compinstall

zstyle ':completion:*' completer _expand _complete _approximate
zstyle ':completion:*' group-name ''
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' list-prompt '%SAt %p: Hit TAB for more, or the character to insert%s'
zstyle ':completion:*' matcher-list '' 'm:{[:lower:]}={[:upper:]}' 'r:|[._-]=** r:|=**' 'l:|=* r:|=*'
zstyle ':completion:*' menu select=long
zstyle ':completion:*' select-prompt '%SScrolling active: current selection at %p%s'
zstyle ':completion:*' use-compctl true
zstyle ':completion:*:descriptions' format '%B%d%b'
zstyle ':completion:*:messages' format '%B%d%b'
zstyle ':completion::*' use-cache on
zstyle :compinstall filename "$HOME/.zshrc"

autoload -Uz compinit
compinit

# End of lines added by compinstall

#zprof # End profiling

# vim: filetype=zsh
