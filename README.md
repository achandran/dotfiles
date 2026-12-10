# dotfiles
Collection of some of my commonly used dotfiles/configs

In MacOS, set Caps Lock to function as Control, Key Repeat to fast

Uncheck font smoothing in general settings

## Kanso day and night

The light palette is Kanso Pearl with `pearlBlue4` (`#4D699B`) for the cursor and `pearlTeal2` (`#6693BF`) with black text for selection. The dark palette is Kanso Ink with `blue3` (`#8BA4B0`). Choose **Auto** in macOS **System Settings → Appearance** for the system's day and night schedule.

Ghostty switches with macOS appearance. Neovim follows the terminal background, and the Firefox theme follows Firefox's light or dark appearance. zsh and fzf read macOS appearance at the prompt. The shell selects the matching Codex, Claude Code, Lazygit, and mpv variant on launch. Relaunch those programs when switching appearance. Ghostty, Firefox's browser chrome, and mpv's on-screen display and subtitles use Berkeley Mono Medium in Pearl and Berkeley Mono Retina in Ink. Terminal apps inherit the font from Ghostty.

- `ghosttyconfig` → `~/.config/ghostty/config`
- `kanso_pearl.conf` and `kanso_ink.conf` → `~/.config/ghostty/themes/`
- `.zshrc` → `~/.zshrc`
- `kanso.zsh` and `prompt.zsh` → `~/.config/zsh/`
- `claude-kanso-pearl.json` and `claude-kanso-ink.json` → `~/.claude/themes/kanso-pearl.json` and `~/.claude/themes/kanso-ink.json`
- `claude-settings.json` → `~/.claude/settings.json`
- `kanso-pearl-blue.tmTheme` and `kanso-ink-blue.tmTheme` → `~/.codex/themes/`. For direct launches, set `theme = "kanso-ink-blue"` under `[tui]` in `~/.codex/config.toml`.
- `lazygitconfig.yml` and `lazygit-kanso-pearl.yml` → `config.yml` and `kanso-pearl.yml` under the directory reported by `lazygit --print-config-dir`.
- `nvim-kanso.lua` → `~/.config/nvim/lua/plugins/colorscheme.lua`
- `userChrome.css` → `chrome/userChrome.css` in the Firefox profile. Use Firefox's System theme to follow macOS with the stylesheet alone.
- `firefox-theme/manifest.json` defines a standalone Firefox theme with both appearances. Load it temporarily via `about:debugging` to preview it.
- `mpv.conf` → `~/.config/mpv/mpv.conf`. The default is Ink when mpv is launched outside the shell.
