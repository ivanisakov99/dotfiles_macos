# -*- shell-script -*-
autoload -Uz promptinit
promptinit

export ENABLE_VCS_INFO="true"
export VCS_INFO_SHOW_TRACKING_BRANCH="true"

export PROMPT='%{[%B%}%* %~%{%b%}]%{%F{yellow}%}%1v%{%f%} %{%F{red}%}%(?..(%?%))%{%f%}
$ '

export RPROMPT=''
