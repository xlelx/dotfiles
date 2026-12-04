[[ -o interactive ]] || return

if (( ! $+functions[_omz_source] )) && [[ -r "${ZSH:-$HOME/.oh-my-zsh}/oh-my-zsh.sh" ]]; then
    export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
    ZSH_THEME=''
    zstyle ':omz:update' mode reminder
    plugins=(git battery)
    if [[ -r "${ZSH_CUSTOM:-$ZSH/custom}/plugins/zsh-vi-mode/zsh-vi-mode.plugin.zsh" ]]; then
        plugins+=(zsh-vi-mode)
    fi
    source "$ZSH/oh-my-zsh.sh"
fi

source "${XDG_CONFIG_HOME:-$HOME/.config}/dotfiles/common.sh"
if (( ! $+functions[zvm_init] )); then
    bindkey -v
fi

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
    alias cd='z'
fi
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
fi
