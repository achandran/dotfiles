# dotfiles
Collection of some of my commonly used dotfiles/configs

In MacOS, set Caps Lock to function as Control, Key Repeat to fast

Uncheck font smoothing in general settings

Set Appearance > Text highlight color to Other and enter Kanso Ink steel blue `#8BA4B0`. The equivalent command is:

`defaults write -g AppleHighlightColor "0.545098 0.643137 0.690196 Other"`

## Kanso Ink file locations

Ghostty (and Rex via theme import) uses `kanso_ink.conf` with a `blue3` cursor (`#8BA4B0`) and `#14171D` text on a `#8BA4B0` blue selection. Terminal apps inherit Berkeley Mono Retina from Ghostty/Rex.

- `ghosttyconfig` → `~/.config/ghostty/config`
- `kanso_ink.conf` → `~/.config/ghostty/themes/kanso_ink.conf` (also importable in Rex under **Settings → Themes**)
- `.zshrc` → `~/.zshrc`
- `prompt.zsh` → `~/.config/zsh/prompt.zsh`
- `claude-kanso-ink.json` → `~/.claude/themes/kanso-ink.json`
- `claude-settings.json` → `~/.claude/settings.json`
- `kanso-ink-blue.tmTheme` → `~/.codex/themes/kanso-ink-blue.tmTheme`. In Codex CLI, set `theme = "kanso-ink-blue"` under `[tui]` in `~/.codex/config.toml`.
- `lazygitconfig.yml` → `config.yml` under the directory reported by `lazygit --print-config-dir`.
- `nvim-kanso.lua` → `~/.config/nvim/lua/plugins/colorscheme.lua`
- `userChrome.css` → `chrome/userChrome.css` in the Firefox profile for Berkeley Mono Retina typography, URL bar layout cleanup, and minimal Kanso Ink blue accent gap-fillers (dialog controls and autocomplete URL links).
- `firefox-theme/` defines the always-dark Kanso Ink Firefox WebExtension theme (`{9b4c174d-9885-4044-90a0-fe4eb41b3339}`, all chrome colors, icon, and metadata).
- `mpv.conf` → `~/.config/mpv/mpv.conf`
