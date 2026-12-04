autoload -Uz vcs_info

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' formats ' [%b%u%c]%m'
zstyle ':vcs_info:*' stagedstr '+'
zstyle ':vcs_info:*' unstagedstr '*'
zstyle ':vcs_info:*' actionformats ' [%a|%b%u%c]'
zstyle ':vcs_info:git:*' check-for-changes false

if [[ -n "$VCS_INFO_SHOW_TRACKING_BRANCH" ]]; then
    zstyle ':vcs_info:git*+set-message:*' hooks git-worktree-status git-untracked git-st git-remotebranch
else
    zstyle ':vcs_info:git*+set-message:*' hooks git-worktree-status git-untracked git-st
fi

# Replaces `check-for-changes`. Reads staged/unstaged state from cached git status
function +vi-git-worktree-status() {
    [[ -z "$_vcs_info_git_status" ]] && return

    # Porcelain V2: Changed entries start with '1' or '2', index state is col 2, worktree is col 3
    if [[ "$_vcs_info_git_status" =~ $'\n1 [^.]. ' || \
          "$_vcs_info_git_status" =~ $'\n2 [^.]. ' ]]; then
        hook_com[staged]+='+'
    fi
    if [[ "$_vcs_info_git_status" =~ $'\n1 .[^.] ' || \
          "$_vcs_info_git_status" =~ $'\n2 .[^.] ' ]]; then
        hook_com[unstaged]+='*'
    fi
}

# Reference https://stackoverflow.com/questions/49744179/zsh-vcs-info-how-to-indicate-if-there-are-untracked-files-in-git
function +vi-git-untracked() {
    [[ -z "$_vcs_info_git_status" ]] && return

    if [[ "$_vcs_info_git_status" == *$'\n? '* ]]; then
        # This will show the marker if there are any untracked files in repo.
        # If instead you want to show the marker only if there are untracked
        # files in $PWD, use:
        # [[ -n $(git ls-files --others --exclude-standard) ]]; then
        hook_com[staged]+='?'
    fi
}

### Compare local changes to remote changes

### git: Show +N/-N when your local branch is ahead-of or behind remote HEAD.
# Make sure you have added misc to your 'formats':  %m
function +vi-git-st() {
    [[ -z "$_vcs_info_git_status" ]] && return

    local ahead behind ab_line
    local -a gitstatus

    ab_line=${${(M)${(f)_vcs_info_git_status}:#'# branch.ab '*}[1]}
    ahead=${ab_line##*+}; ahead=${ahead%% *}
    (("$ahead")) && gitstatus+=("↑ ${ahead}")

    behind=${ab_line##*-}
    (("$behind")) && gitstatus+=("↓ ${behind}")

    if [[ -n "$gitstatus" ]]; then
        hook_com[misc]+=" [${(j:/:)gitstatus}]"
    fi
}

### git: Show remote branch name for remote-tracking branches
function +vi-git-remotebranch() {
    [[ -z "$_vcs_info_git_status" ]] && return

    local remote upstream_line

    # Are we on a remote-tracking branch?
    upstream_line=${${(M)${(f)_vcs_info_git_status}:#'# branch.upstream '*}[1]}
    remote=${upstream_line##* } # everything after last space
    [[ -z "$remote" ]] && return

    # Only show the name of the tracking branch if it differs from the name
    # of the local branch
    if [[ ${remote#*/} == "${hook_com[branch]}" ]]; then
        remote=${remote%/*}
    fi

    if [[ -n ${remote} ]]; then
        if [[ ${#remote} -gt 25 ]]; then
            hook_com[branch]="${hook_com[branch]} >> ..${remote[-25, ${#remote}]}"
        else
            hook_com[branch]="${hook_com[branch]} >> ${remote}"
        fi
    fi
}

function precmd_vcs_info() {
    # Run ONE git call and cache it for all hooks to consume
    if ! _vcs_info_git_status=$(git status --porcelain=v2 --branch 2>/dev/null); then
        _vcs_info_git_status=''
    fi

    vcs_info
    psvar=()
    [[ -n $vcs_info_msg_0_ ]] && psvar[1]="$vcs_info_msg_0_"
}

typeset -ga precmd_functions
precmd_functions+=('precmd_vcs_info')
precmd_functions+=('__git_maybe_fetch')
