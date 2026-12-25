# dotfiles
Collection of some of my commonly used dotfiles/configs

In MacOS, set Caps Lock to function as Control, Key Repeat to fast

Uncheck font smoothing in general settings

Set Appearance > Text highlight color to Other and enter Kanso Pearl `pearlBlue3` `#9FB5C9`. The equivalent command is:

`defaults write -g AppleHighlightColor "0.623529 0.709804 0.788235 Other"`

## Kanso Pearl file locations

Ghostty (and Rex via theme import) uses `kanso_pearl.conf` with a `pearlBlue4` cursor (`#4D699B`) and `pearlBlack0` text (`#22262D`) on a `pearlBlue3` blue selection (`#9FB5C9`), plus `pearlBlue1` (`#C7D7E0`) for passive search highlights. Every color across all configs comes straight from `webhooked/kanso.nvim`. Terminal apps inherit Berkeley Mono Medium from Ghostty/Rex.

- `ghosttyconfig` → `~/.config/ghostty/config`
- `kanso_pearl.conf` → `~/.config/ghostty/themes/kanso_pearl.conf` (also importable in Rex under **Settings → Themes**)
- `.zshrc` → `~/.zshrc`
- `prompt.zsh` → `~/.config/zsh/prompt.zsh`
- `claude-kanso-pearl.json` → `~/.claude/themes/kanso-pearl.json`
- `claude-settings.json` → `~/.claude/settings.json`
- `kanso-pearl-blue.tmTheme` → `~/.codex/themes/kanso-pearl-blue.tmTheme`. In Codex CLI, set `theme = "kanso-pearl-blue"` under `[tui]` in `~/.codex/config.toml`.
- `lazygitconfig.yml` → `config.yml` under the directory reported by `lazygit --print-config-dir`.
- `nvim-kanso.lua` → `~/.config/nvim/lua/plugins/colorscheme.lua`
- `userChrome.css` → `chrome/userChrome.css` in the Firefox profile for Berkeley Mono Medium typography, URL bar layout cleanup, and minimal blue accent gap-fillers (dialog controls and autocomplete URL links).
- `firefox-theme/` defines the Kanso Pearl Firefox WebExtension theme (`{6e672cb1-6c50-48b1-8d2e-57cf6fa39007}`, all chrome colors, icon, and metadata, with light chrome and light website appearance).
- `mpv.conf` → `~/.config/mpv/mpv.conf`
