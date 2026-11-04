# dotfiles

Personal Linux dotfiles for a **niri + ghostty + rofi + zsh** setup, plus editor and app configs.

The repository mirrors the layout of `$HOME`, so tracked files map directly to their real paths.

## Contents

| Path | What it configures |
| --- | --- |
| `.zshrc`, `.bashrc`, `.bash_profile` | Shell environment, aliases, PATH, zoxide, Oh My Zsh |
| `.oh-my-zsh/custom/themes/half-life.zsh-theme` | Custom `half-life` Oh My Zsh theme |
| `.config/niri/config.kdl` | niri Wayland compositor |
| `.config/ghostty/` | Ghostty terminal (config + `monokai-vivid` theme) |
| `.config/rofi/` | Rofi launcher (type-6/style-7, color schemes, theme images) |
| `.config/zed/settings.json` | Zed editor |
| `.config/lazygit/config.yml` | Lazygit |
| `.config/easyeffects/` | EasyEffects DB settings |
| `.config/environment.d/10-user-local.conf` | User environment variables |
| `.config/kdenliverc` | Kdenlive |
| `.config/mimeapps.list`, `.config/xdg-terminals.list` | Default apps / terminal |
| `.config/user-dirs.dirs`, `.config/user-dirs.locale` | XDG user directories |
| `.local/share/applications/*.desktop` | Zen Browser / Buzz user-local launchers |
| `.gitconfig` | Git identity and GitHub credential helper |

## Install

```sh
git clone https://github.com/jonrenzo/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

`install.sh` symlinks each tracked file into `$HOME`. Any existing file is moved to
`<name>.bak.<timestamp>` first, so nothing is overwritten or deleted.

Requirements / assumptions:

- Arch-based Linux (configs reference `/usr/bin`, `pacman`-installed tools, and Flatpak exports).
- `zsh`, Oh My Zsh, `zoxide`, `ghostty`, `niri`, `rofi`, and a Nerd Font (JetBrainsMono Nerd Font).
- The paths in `niri/config.kdl` and `environment.d/10-user-local.conf` use `/home/cpow`; adjust
  them if your username differs.

## Not included (on purpose)

This is a **public** repo, so credentials and private application data are excluded:

- `.config/gh/hosts.yml` — GitHub OAuth token
- `.config/opencode/service.json` — local service password
- `.config/pulse/cookie` — audio auth cookie
- `.config/Signal/` — Signal message database
- `.config/zen/` — Zen Browser profile
- `.config/obsidian/` — Obsidian vault data
- `.config/dconf/`, `.config/spotify/` — desktop/session state
- `~/.gemini/`, `~/.mesh-llm/` — OAuth credentials and owner keystore
- shell history files
