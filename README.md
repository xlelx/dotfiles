# Dotfiles

Personal shell, prompt, and editor settings for macOS and Linux.

## Install the base

Keep the checkout in a fixed location. From the checkout, run:

```sh
./install.sh
```

The script creates links under `$XDG_CONFIG_HOME` or `~/.config`. It reports and keeps files that already exist. Fish, Starship, Jujutsu, and Herdr use their app paths. Install the apps you use separately.

To load the base in Zsh, add this line to `~/.zshrc`:

```zsh
source "${XDG_CONFIG_HOME:-$HOME/.config}/dotfiles/zsh.zsh"
```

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
