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
repo, in `WALLPAPER_DIR` (default `~/Pictures/wallpapers`).

Vicinae ships a user service. Enable it once instead of tracking a symlink:

```bash
systemctl --user enable --now vicinae.service
```

## Helper scripts

| Script | What it does |
| ------ | ------------ |
| `sweep` | Frees disk space: caches, logs, old trash; optional project build output. `sweep --dry-run` previews |
| `random-wall` | Sets a random wallpaper (Hyprland, GNOME/Budgie, XFCE, sway/i3) |

`update` is a shell alias for `topgrade`, which auto-detects everything
(system packages, flatpak, firmware, runtimes and tool updaters). `SUPER+P`
toggles the laptop panel through `hypr/scripts/display`.

## Portability

Machine-specific values have env-var overrides whose defaults are this repo's
values, so everything works unchanged here and adapts elsewhere. Personal taste
(colours, fonts, keybinds, app choices) stays in the files, meant to be edited.

| Variable | Used by | Controls | Default |
| -------- | ------- | -------- | ------- |
| `SWEEP_TRASH_DAYS` | sweep | Empty trash only after N days (0 = never) | `7` |
| `SWEEP_JOURNAL_AGE` | sweep | Age before system logs are vacuumed | `3d` |
| `SWEEP_COREDUMP_DAYS` | sweep | Age before crash dumps are deleted | `7` |
| `SWEEP_COREDUMP_DIR` | sweep | Coredump directory | `/var/lib/systemd/coredump` |
| `SWEEP_CONTAINERS` | sweep | `1` = also prune stopped containers | off |
| `SWEEP_FLATPAK_UNUSED` | sweep | `0` = keep unused runtimes | `1` |
| `SWEEP_PROJECTS` | sweep | Colon-separated roots scanned for build artifacts | off |
| `WALLPAPER_DIR` | random-wall | Where wallpapers live | `~/Pictures/wallpapers` |
| `WALL_SUBDIR` | random-wall | Default wallpaper subdirectory | `nord` |
| `WALL_EXT` | random-wall | File types to pick from | `jpg jpeg png webp` |
| `BUILTIN_PREFIX` | display | Name prefix of the laptop panel | `eDP-` |
| `BUILTIN_SCALE` | display | Scale when re-enabling the panel | `HYPR_MONITOR_INTERNAL_SCALE` or `1.5` |
| `DISPLAY_MODE` / `DISPLAY_SCALE` | display | Override mode/scale when re-enabling | panel max |
| `KEYRING_COMPONENTS` | session-init | Components started by gnome-keyring | `secrets,ssh` |
| `HYPR_MONITOR_MAIN` / `HYPR_MONITOR_INTERNAL` | hyprland.lua | Output names | `HDMI-A-1` / `eDP-1` |
| `HYPR_MONITOR_MAIN_MODE` / `HYPR_MONITOR_MAIN_SCALE` | hyprland.lua | Primary output mode/scale | `1920x1080@74.97` / `1` |
| `HYPR_MONITOR_INTERNAL_MODE` / `HYPR_MONITOR_INTERNAL_SCALE` / `HYPR_MONITOR_INTERNAL_POSITION` | hyprland.lua | Laptop panel mode/scale/position | `1920x1080@60` / `1.5` / `1920x0` |
| `HYPR_TERMINAL` / `HYPR_FILEMANAGER` / `HYPR_LAUNCHER` | keybindings.lua | Apps on Super+Return/E/R | `ghostty` / `nautilus` / `vicinae` |
| `HYPR_SCREENSHOT` | keybindings.lua | Command for Super+Shift+S | `hyprshot -m region --clipboard-only` |
| `GVFS_VERSION` / `GVFS_PREFIX` | gvfs build.sh | Source version / install prefix | `1.60.3` / `~/.local/opt/gvfs-metadata-patched` |
| `GVFS_METADATA_PATCHED` / `GVFSD_METADATA` | gvfsd-metadata-local | Patched / fallback daemon paths | `~/.local/opt/...` / auto-detected |
| `SECRETS_FILE` | mybash | Untracked secrets file | `~/.secrets.env` |
| `DOTFILES_DIR` / `DEV_DIR` | mybash | Targets of `dot` / `dev` | `~/dotfiles` / `~/Documents/GitHub` |
| `STRIPE_CONFIG_DIR` / `STRIPE_DIR` | mybash | Directories mounted by `stripe` | `~/.config/stripe` / `~/.stripe` |
| `GIT_AUTHOR_*` / `GIT_COMMITTER_*` | git | Commit identity | values in `git-stow/.gitconfig` |

TOML/JSON configs (ashell, topgrade, gtk, ghostty, zed, yazi, fastfetch, pi,
vicinae, mimeapps) have no env expansion and are personal by design. On a new
machine set ashell's `outputs` to your monitor (or remove the key for all
outputs) and topgrade's `git.repos` to your dev tree.

## License

MIT
