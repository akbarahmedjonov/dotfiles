# dotfiles

Configs for my Linux desktop: an Umbriel (Wayland) compositor with the Noctalia shell, plus the tools I use in it. The theme everywhere is [Rosé Pine](https://rosepinetheme.com).

| Directory   | App                                   |
| ----------- | ------------------------------------- |
| `umbriel`   | Umbriel compositor, keybinds, theme   |
| `noctalia`  | Noctalia shell settings (not tracked) |
| `fish`      | Fish shell, Tide prompt               |
| `kitty`     | Kitty terminal                        |
| `helix`     | Helix editor                          |
| `tmux`      | tmux                                  |
| `fastfetch` | fastfetch                             |

## Install

The layout mirrors `~/.config`, so GNU Stow works:

```sh
git clone git@github.com:akbarahmedjonov/dotfiles.git ~/dotfiles
cd ~/dotfiles

# back up anything you already have in place
stow -t ~ fish kitty helix tmux fastfetch umbriel
```

Without Stow, symlink the inner directories by hand:

```sh
ln -s ~/dotfiles/kitty/.config/kitty ~/.config/kitty
# ...same for the rest
```

## Notes

- Paths in `fish/.config/fish/config.fish` are hardcoded to `/home/user`. Fix them before using it.
- `umbriel/.config/umbriel/config.toml` pins the laptop panel (`eDP-1`, 1920x1200). Run `umbriel outputs` and adjust for your machine.
- `tmux/.config/tmux` is a nested clone of a separate repo. Delete its `.git` if you'd rather track `tmux.conf` from here.
- Kitty's theme is in `current-theme.conf` and included from `kitty.conf`.
- Tide and its generated functions live under `fish/.config/fish/functions`; `fish_variables` changes itself as you use the shell.

## Keys

Umbriel uses `Mod` (Super) and tmux uses `Ctrl+Space` (or `Ctrl+b`). Both are configured in their respective files.
