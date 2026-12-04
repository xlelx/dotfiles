#!/bin/sh
set -eu

repo=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)
config_home=${XDG_CONFIG_HOME:-"$HOME/.config"}
codex_home=${CODEX_HOME:-"$HOME/.codex"}
case "$config_home" in
    /*) ;;
    *) printf '%s\n' 'XDG_CONFIG_HOME must be an absolute path.' >&2; exit 1 ;;
esac
case "$codex_home" in
    /*) ;;
    *) printf '%s\n' 'CODEX_HOME must be an absolute path.' >&2; exit 1 ;;
esac

link_path() {
    source_path=$1
    dest=$2

    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$source_path" ]; then
        printf 'Already linked: %s\n' "$dest"
    elif [ -e "$dest" ] || [ -L "$dest" ]; then
        printf 'Kept existing: %s\n' "$dest"
    else
        mkdir -p "$(dirname -- "$dest")"
        ln -s "$source_path" "$dest"
        printf 'Linked: %s\n' "$dest"
    fi
}

link_config() {
    link_path "$repo/config/$1" "$config_home/$2"
}

link_config shell/common.sh dotfiles/common.sh
link_config shell/bash.sh dotfiles/bash.sh
link_config shell/zsh.zsh dotfiles/zsh.zsh
link_config fish/20-dotfiles.fish fish/conf.d/20-dotfiles.fish
link_config git/config dotfiles/gitconfig
link_config jj/config.toml jj/conf.d/20-dotfiles.toml
link_config herdr/config.toml herdr/config.toml
link_config starship.toml starship.toml
link_path "$repo/config/codex/AGENTS.md" "$codex_home/AGENTS.md"
