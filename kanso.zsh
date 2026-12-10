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

  local accent border region_bg region_fg selection selection_fg selection_match
  case "$variant" in
    pearl)
      accent='#4D699B' border='#9F9F99'
      region_bg='#6693BF' region_fg='#000000'
      selection=$region_bg selection_fg=$region_fg selection_match=$region_fg
      ;;
    ink)
      accent='#8BA4B0' border='#4B4E57'
      region_bg=$accent region_fg='#14171D'
      selection='#223249' selection_fg=-1 selection_match=$accent
      ;;
  esac

  zle_highlight=(
    "region:fg=$region_fg,bg=$region_bg"
    "paste:fg=$region_fg,bg=$region_bg"
  )
  export FZF_DEFAULT_OPTS="--color=base16,bg+:$selection,fg+:${selection_fg}:regular,hl:$accent,hl+:${selection_match}:bold,pointer:$selection_match,prompt:$accent,marker:$accent,border:$border,gutter:-1"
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
  if [[ $(_kanso_variant) == pearl && -z ${LG_CONFIG_FILE-} ]]; then
    config_dir=$(command lazygit --print-config-dir) || return
    if [[ -r "$config_dir/kanso-pearl.yml" ]]; then
      LG_CONFIG_FILE="$config_dir/config.yml,$config_dir/kanso-pearl.yml" command lazygit "$@"
      return
    fi
  fi
  command lazygit "$@"
}

mpv() {
  command mpv --profile="kanso-$(_kanso_variant)" "$@"
}
