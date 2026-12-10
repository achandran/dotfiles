# Shared prompt: sourced by ~/.zshrc and by the Claude Code status line
# (~/.claude/settings.json), so both render the same info line.

# Load version control information
autoload -Uz vcs_info
precmd() { vcs_info }
# Format the vcs_info_msg_0_ variable
zstyle ':vcs_info:git:*' formats '(%F{5}%b%f)'

setopt PROMPT_SUBST

# Use the active terminal palette for the username, host, path, and Git branch.
PROMPT_INFO='%F{2}%n%f@%F{3}%m%f:%F{4}%~ %f${vcs_info_msg_0_}%f'

# The $ is green after success and red after a failed command.
PS1="${PROMPT_INFO}"$'\n''%(?.%F{2}.%F{1})$%f '
