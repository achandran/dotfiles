# Shared prompt: sourced by ~/.zshrc and by the Claude Code status line
# (~/.claude/settings.json), so both render the same info line.

# Load version control information
autoload -Uz vcs_info
precmd() { vcs_info }
# Format the vcs_info_msg_0_ variable
zstyle ':vcs_info:git:*' formats '(%F{5}%b%F{7})'

setopt PROMPT_SUBST

# Gruvbox Material Dark green username, yellow hostname, blue path, and purple branch.
PROMPT_INFO='%F{2}%n%F{7}@%F{3}%m%F{7}:%F{4}%~ %F{7}${vcs_info_msg_0_}%f'

# The $ is green after success and red after a failed command.
PS1="${PROMPT_INFO}"$'\n''%(?.%F{2}.%F{1})$%f '
