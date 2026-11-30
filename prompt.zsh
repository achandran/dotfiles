# Shared prompt: sourced by ~/.zshrc and by the Claude Code status line
# (~/.claude/settings.json), so both render the same info line.

# Load version control information
autoload -Uz vcs_info
precmd() { vcs_info }
# Format the vcs_info_msg_0_ variable
zstyle ':vcs_info:git:*' formats '(%b)'

setopt PROMPT_SUBST

# Palette indices, so the prompt follows the Ghostty theme (Everforest Dark Medium names shown).
# user purple, host aqua, path blue, branch yellow, separators grey1.
PROMPT_INFO='%F{5}%n%F{8}@%F{6}%m%F{8}:%F{4}%~ %F{3}${vcs_info_msg_0_}%f'

# The $ is green after success and red after a failed command.
PS1="${PROMPT_INFO}"$'\n''%(?.%F{2}.%F{1})$%f '
