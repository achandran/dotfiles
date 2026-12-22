# dotfiles
Collection of some of my commonly used dotfiles/configs

In MacOS, set Caps Lock to function as Control, Key Repeat to fast

Uncheck font smoothing in general settings

Set Appearance > Text highlight color to Other and enter Kanso Pearl `pearlBlue3` `#9FB5C9`:

`defaults write -g AppleHighlightColor "0.623529 0.709804 0.788235 Other"`

## Kanso Pearl & Ink (OS light/dark switching)

The light theme is **Kanso Pearl** with **Berkeley Mono Medium** (`pearlBlue4` `#4D699B` cursor, `pearlBlack0` `#22262D` text on `pearlBlue3` `#9FB5C9` selection, `pearlBlue1` `#C7D7E0` passive search). The dark theme is **Kanso Ink** with **Berkeley Mono Retina** (`blue3` `#8BA4B0` cursor and selection with `inkBg0` `#14171D` text, `altBlue1` `#223249` passive search and row highlights). Every color across all configs comes straight from `webhooked/kanso.nvim`.

Choose **Auto** (or toggle Light/Dark) in macOS **System Settings → Appearance**:
- **Ghostty** switches colors and font (`Berkeley Mono Medium` ↔ `Berkeley Mono Retina`) live via `theme = light:kanso_pearl.conf,dark:kanso_ink.conf`. Terminal apps inherit the active font from Ghostty.
- **Neovim** switches live between `pearl` and `ink` via `kanso.nvim`'s `background` option following the terminal.
- **Firefox** switches live between `theme` (Pearl) and `dark_theme` (Ink), and `userChrome.css` switches font (`Berkeley Mono Medium` ↔ `Berkeley Mono Retina`) and accent gap-fillers via `@media (prefers-color-scheme: dark)`.
- **zsh** and **fzf** update automatically at each prompt via `kanso.zsh` and `prompt.zsh`.
- **Claude Code**, **Codex CLI**, **Lazygit**, and **mpv** pick the matching Pearl or Ink variant on launch via shell wrappers in `kanso.zsh` (relaunch them after switching appearance).

- `ghosttyconfig` → `~/.config/ghostty/config`
- `kanso_pearl.conf` and `kanso_ink.conf` → `~/.config/ghostty/themes/` (also importable in Rex under **Settings → Themes**)
- `.zshrc` → `~/.zshrc`
- `kanso.zsh` and `prompt.zsh` → `~/.config/zsh/`
- `claude-kanso-pearl.json` and `claude-kanso-ink.json` → `~/.claude/themes/kanso-pearl.json` and `~/.claude/themes/kanso-ink.json`
- `claude-settings.json` → `~/.claude/settings.json`
- `kanso-pearl-blue.tmTheme` and `kanso-ink-blue.tmTheme` → `~/.codex/themes/`. For direct launches outside zsh, set `theme = "kanso-pearl-blue"` under `[tui]` in `~/.codex/config.toml`.
- `lazygitconfig.yml` and `lazygit-kanso-ink.yml` → `config.yml` and `kanso-ink.yml` under the directory reported by `lazygit --print-config-dir`.
- `nvim-kanso.lua` → `~/.config/nvim/lua/plugins/colorscheme.lua`
- `userChrome.css` → `chrome/userChrome.css` in the Firefox profile for light/dark Berkeley Mono font switching, URL bar layout cleanup, and minimal blue accent gap-fillers.
- `firefox-theme/` defines the dual-mode Kanso Pearl & Ink Firefox WebExtension theme (`{6e672cb1-6c50-48b1-8d2e-57cf6fa39007}`, version `2.0.0`).
- `mpv.conf` → `~/.config/mpv/mpv.conf` (defines `[kanso-pearl]` and `[kanso-ink]` profiles; defaults to Pearl outside zsh).
