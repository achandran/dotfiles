# dotfiles
Collection of some of my commonly used dotfiles/configs

In MacOS, set Caps Lock to function as Control, Key Repeat to fast

Uncheck font smoothing in general settings

Set Appearance > Text highlight color to Other and enter Gruvbox Material green `#A9B665`. The equivalent command is:

`defaults write -g AppleHighlightColor "0.662745 0.713725 0.396078 Other"`

## Gruvbox Material Dark file locations

Ghostty (and Rex via theme import) uses `gruvbox_material_dark.conf` with a green cursor (`#A9B665`) and black text on a green selection. Terminal apps inherit Berkeley Mono Retina from Ghostty/Rex.

- `ghosttyconfig` → `~/.config/ghostty/config`
- `gruvbox_material_dark.conf` → `~/.config/ghostty/themes/gruvbox_material_dark.conf` (also importable in Rex under **Settings → Themes**)
- `.zshrc` → `~/.zshrc`
- `prompt.zsh` → `~/.config/zsh/prompt.zsh`
- `claude-gruvbox-material-dark.json` → `~/.claude/themes/gruvbox-material-dark.json`
- `claude-settings.json` → `~/.claude/settings.json`
- `gruvbox-material-dark-olive.tmTheme` → `~/.codex/themes/gruvbox-material-dark-olive.tmTheme`. In Codex CLI, set `theme = "gruvbox-material-dark-olive"` under `[tui]` in `~/.codex/config.toml`.
- `lazygitconfig.yml` → `config.yml` under the directory reported by `lazygit --print-config-dir`.
- `nvim-gruvbox-material.lua` → `~/.config/nvim/lua/plugins/colorscheme.lua`
- `userChrome.css` → `chrome/userChrome.css` in the Firefox profile for Berkeley Mono Retina typography, URL bar layout cleanup, and minimal olive accent gap-fillers (dialog controls and autocomplete URL links).
- `firefox-theme/` defines the Gruvbox Material Dark — Olive Firefox WebExtension theme (all chrome colors, icon, and metadata). Website appearance follows the system by default.
- `mpv.conf` → `~/.config/mpv/mpv.conf`
