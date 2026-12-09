# shellcheck shell=bash
[[ -n ${BASH_VERSION:-} && $- == *i* ]] || return 0
if command -v dircolors >/dev/null; then eval "$(dircolors -b)"; fi
