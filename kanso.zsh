# Use macOS appearance for tools that choose a fixed palette at launch.
_kanso_variant() {
  case "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" in
    Dark) print -r -- ink ;;
    *) print -r -- pearl ;;
  esac
}

_kanso_terminal_colors() {
  local variant=$(_kanso_variant)
  [[ ${_kanso_terminal_variant-} == "$variant" ]] && return 0

  local accent border region_bg region_fg selection selection_fg hl_match pointer
  case "$variant" in
    pearl)
      # Official kanso.nvim Pearl: pearlBlue4, pearlGray4, pearlBlue3, pearlBlack0
      accent='#4D699B' border='#9F9F99'
      region_bg='#9FB5C9' region_fg='#22262D'
      selection='#9FB5C9' selection_fg='#22262D' hl_match='#22262D' pointer='#22262D'
      ;;
    ink)
      # Official kanso.nvim Ink: blue3, inkBg4, altBlue1, blue, inkBg0
      accent='#8BA4B0' border='#4B4E57'
      region_bg='#8BA4B0' region_fg='#14171D'
      selection='#223249' selection_fg=-1 hl_match='#7FB4CA' pointer='#8BA4B0'
      ;;
  esac

  zle_highlight=(
    "region:fg=$region_fg,bg=$region_bg"
    "paste:fg=$region_fg,bg=$region_bg"
  )
  export FZF_DEFAULT_OPTS="--color=base16,bg+:$selection,fg+:${selection_fg}:regular,hl:${accent}:bold,hl+:${hl_match}:bold:underline,pointer:$pointer,prompt:$accent,marker:$accent,border:$border,gutter:-1"
  typeset -g _kanso_terminal_variant=$variant
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _kanso_terminal_colors
_kanso_terminal_colors

codex() {
  command codex -c "tui.theme=\"kanso-$(_kanso_variant)-blue\"" "$@"
}

claude() {
  local arg
  for arg in "$@"; do
    case "$arg" in
      --settings|--settings=*) command claude "$@"; return ;;
      --) break ;;
    esac
  done
  command claude --settings "{\"theme\":\"custom:kanso-$(_kanso_variant)\"}" "$@"
}

lazygit() {
  local config_dir
  if [[ $(_kanso_variant) == ink && -z ${LG_CONFIG_FILE-} ]]; then
    config_dir=$(command lazygit --print-config-dir) || return
    if [[ -r "$config_dir/kanso-ink.yml" ]]; then
      LG_CONFIG_FILE="$config_dir/config.yml,$config_dir/kanso-ink.yml" command lazygit "$@"
      return
    fi
  fi
  command lazygit "$@"
}

mpv() {
  command mpv --profile="kanso-$(_kanso_variant)" "$@"
}
