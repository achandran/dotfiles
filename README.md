# dotfiles
Collection of some of my commonly used dotfiles/configs

In MacOS, set Caps Lock to function as Control, Key Repeat to fast

Uncheck font smoothing in general settings

Set Appearance > Text highlight color to Other and enter Gruvbox Material green `#A9B665`. The equivalent command is:

`defaults write -g AppleHighlightColor "0.662745 0.713725 0.396078 Other"`

## Gruvbox Material Dark file locations

Ghostty uses its bundled Gruvbox Material Dark theme with a green cursor and black text on a green selection. Terminal apps inherit Berkeley Mono Retina from Ghostty.

- `ghosttyconfig` → `~/.config/ghostty/config`
- `.zshrc` → `~/.zshrc`
- `prompt.zsh` → `~/.config/zsh/prompt.zsh`
- `claude-gruvbox-material-dark.json` → `~/.claude/themes/gruvbox-material-dark.json`
- `claude-settings.json` → `~/.claude/settings.json`
- `lazygitconfig.yml` → `~/Library/Application Support/lazygit/config.yml`
- `nvim-gruvbox-material.lua` → `~/.config/nvim/lua/plugins/colorscheme.lua`
- `userChrome.css` → `chrome/userChrome.css` in the Firefox profile
- `mpv.conf` → `~/.config/mpv/mpv.conf`
- `gruvbox-material-dark-olive.tmTheme` → `~/.codex/themes/gruvbox-material-dark-olive.tmTheme`. In Codex CLI, set `theme = "gruvbox-material-dark-olive"` under `[tui]` in `~/.codex/config.toml`.
