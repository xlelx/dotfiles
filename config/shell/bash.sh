# shellcheck shell=bash

case $- in
    *i*) ;;
    *) return ;;
esac

# shellcheck source=common.sh
. "${XDG_CONFIG_HOME:-$HOME/.config}/dotfiles/common.sh"
set -o vi

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init bash)"
    alias cd='z'
fi
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init bash)"
fi
