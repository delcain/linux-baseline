# shellcheck shell=bash
HISTSIZE=20000
HISTFILESIZE=50000
HISTCONTROL=ignoreboth:erasedups
HISTTIMEFORMAT='%d/%m/%Y %H:%M:%S  '
shopt -s histappend checkwinsize cmdhist
if [[ $(declare -p PROMPT_COMMAND 2>/dev/null) != *'history -a'* ]]; then
  PROMPT_COMMAND+=('history -a')
fi
