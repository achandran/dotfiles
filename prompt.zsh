# Shared prompt: sourced by ~/.zshrc and by the Claude Code status line
# (~/.claude/settings.json), so both render the same info line.

# Load version control information
autoload -Uz vcs_info
precmd() { vcs_info }
# Format the vcs_info_msg_0_ variable
zstyle ':vcs_info:git:*' formats '(%b)'

setopt PROMPT_SUBST

_kanso_prompt_colors() {
  local variant=${_kanso_terminal_variant-}
  if [[ -z $variant ]]; then
    # The Claude Code status line sources this file on its own.
    case "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" in
      Dark) variant=ink ;;
      *) variant=pearl ;;
    esac
  fi

  case $variant in
    ink)
      # Official kanso.nvim Ink: fg, gray3, violet, blue3, yellow3
      _kanso_prompt_user='#C5C9C7' _kanso_prompt_host='#938AA9'
      _kanso_prompt_path='#8BA4B0' _kanso_prompt_branch='#C4B28A'
      _kanso_prompt_separator='#909398'
      ;;
    pearl)
      # Official kanso.nvim Pearl: pearlBlack0, pearlGray3, pearlViolet4, pearlBlue4, pearlYellow
      _kanso_prompt_user='#22262D' _kanso_prompt_host='#624C83'
      _kanso_prompt_path='#4D699B' _kanso_prompt_branch='#77713F'
      _kanso_prompt_separator='#6D6D69'
      ;;
  esac
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _kanso_prompt_colors
_kanso_prompt_colors

PROMPT_INFO='%F{${_kanso_prompt_user}}%n%F{${_kanso_prompt_separator}}@%F{${_kanso_prompt_host}}%m%F{${_kanso_prompt_separator}}:%F{${_kanso_prompt_path}}%~%f %F{${_kanso_prompt_branch}}${vcs_info_msg_0_}%f'

# The $ uses the default foreground color after success and red after a failed command.
PS1="${PROMPT_INFO}"$'\n''%(?.%f.%F{1})$%f '
