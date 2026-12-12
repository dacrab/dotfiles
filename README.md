# dotfiles

My Linux desktop, managed with [Stow](https://www.gnu.org/software/stow/).

| Package | What it is |
| ------- | ---------- |
| `hypr-stow` | Hyprland window manager |
| `ashell-stow` | Desktop bar, notifications and power menu |
| `vicinae-stow` | App launcher |
| `ghostty-stow` | Terminal |
| `gtk-stow` | GTK theme, cursor, fonts |
| `fontconfig-stow` | Fontconfig overrides (font rendering, Windows font metric aliases) |
| `mimeapps-stow` | Default applications |
| `git-stow` | Git settings |
| `gh-stow` | GitHub CLI settings |
| `fastfetch-stow` | System info shown when a terminal opens |
| `atuin-stow` | Shell history settings |
| `zed-stow` | Zed editor |
| `yazi-stow` | Terminal file manager |
| `opencode-stow` | opencode (AI coding agent) config |
| `pi-stow` | Pi (oh-my-pi) config; credentials and runtime state stay outside the repo |
| `topgrade-stow` | One-command system updater |
| `scripts-stow` | Helper scripts (see below) |
| `mybash` | Shell setup + prompt (git submodule) |

## Install

```bash
git clone --recursive https://github.com/dacrab/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow mybash git-stow gh-stow scripts-stow ghostty-stow fastfetch-stow \
     atuin-stow gtk-stow fontconfig-stow mimeapps-stow zed-stow yazi-stow \
     topgrade-stow opencode-stow pi-stow
stow hypr-stow ashell-stow vicinae-stow
```

Each `*-stow` folder links its files into `$HOME`, so there is one copy of
every config and it stays under version control.

- `stow <package>` turns a package on; `stow -D <package>` turns it off
- `stow -R <package>` refreshes links after adding or removing files
- `stow --simulate <package>` previews without changing anything

Wallpapers are not tracked: they are large binaries and live outside the
repo, in `~/Pictures/wallpapers`.

Vicinae ships a user service. Enable it once instead of tracking a symlink:

```bash
systemctl --user enable --now vicinae.service
```

## Helper scripts

| Script | What it does |
| ------ | ------------ |
| `sweep` | Frees disk space: caches, logs, old trash; optional project build output. `sweep --dry-run` previews |
| `random-wall` | Sets a random wallpaper (Hyprland) |

`update` is a shell alias for `topgrade`, which auto-detects everything
(system packages, flatpak, firmware, runtimes and tool updaters). `SUPER+P`
toggles the laptop panel through `hypr/scripts/display`.

## Portability

Machine-specific values (monitor names/modes, wallpaper directory, paths,
apps) are literals in the files — edit them for a different machine. Only
conventional env vars that tools themselves define are respected:
`EDITOR`/`VISUAL`, `BUN_INSTALL`, `GOTOOLCHAIN`, `LIBVIRT_DEFAULT_URI`,
`TMPDIR`, and the `XDG_*_HOME` family.

TOML/JSON configs (ashell, topgrade, gtk, ghostty, zed, yazi, fastfetch, pi,
vicinae, mimeapps) have no env expansion and are personal by design. On a new
machine set ashell's `outputs` to your monitor (or remove the key for all
outputs) and topgrade's `git.repos` to your dev tree.

## License

MIT
