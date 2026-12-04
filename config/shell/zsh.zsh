[[ -o interactive ]] || return

source "${XDG_CONFIG_HOME:-$HOME/.config}/dotfiles/common.sh"
bindkey -v

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
    alias cd='z'
fi
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
fi
