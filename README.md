# Dotfiles

Personal shell, prompt, and editor settings for macOS and Linux.

## Install the base

Keep the checkout in a fixed location. From the checkout, run:

```sh
./install.sh
```

The script creates links under `$XDG_CONFIG_HOME` or `~/.config`. It also links global Codex guidance under `$CODEX_HOME` or `~/.codex`. It reports and keeps files that already exist. Fish, Starship, Jujutsu, Herdr, and Codex use their app paths. Install the apps you use separately.

To load the base in Zsh, add this line to `~/.zshrc`:

```zsh
source "${XDG_CONFIG_HOME:-$HOME/.config}/dotfiles/zsh.zsh"
```

Install [Oh My Zsh](https://ohmyz.sh/) to load the `git` and `battery` plugins. The base uses `~/.oh-my-zsh` unless you set `ZSH` before you load it. Install [zsh-vi-mode](https://github.com/jeffreytse/zsh-vi-mode) under `${ZSH_CUSTOM:-$ZSH/custom}/plugins/zsh-vi-mode` to use that plugin. If the plugin is absent, the base uses Zsh's built-in vi mode.

To use the base's plugin list, replace your existing Oh My Zsh startup block with the source line above. Oh My Zsh gives update reminders, and Starship sets the prompt when installed.

To load the base in Bash, add this line to `~/.bashrc`:

```bash
. "${XDG_CONFIG_HOME:-$HOME/.config}/dotfiles/bash.sh"
```

For Bash login shells, make sure `~/.bash_profile` loads `~/.bashrc`.

To load the Git defaults, run this command once:

```sh
git config --global --add include.path "${XDG_CONFIG_HOME:-$HOME/.config}/dotfiles/gitconfig"
```

## Keep local settings separate

Keep your Git and Jujutsu identity outside the checkout. Load private Bash and Zsh settings after the base. Put local Fish settings in `fish/conf.d/90-local.fish`. Put local Jujutsu settings in `jj/conf.d/90-local.toml`. Add any private Git includes after the base include in `~/.gitconfig`.

To customize a linked Starship or Herdr config for one machine, replace the link with a local config file. Changes made through the link update this checkout.
