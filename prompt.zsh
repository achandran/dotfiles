# Shared prompt: sourced by ~/.zshrc and by the Claude Code status line
# (~/.claude/settings.json), so both render the same info line.

# Load version control information
autoload -Uz vcs_info
precmd() { vcs_info }
# Format the vcs_info_msg_0_ variable
zstyle ':vcs_info:git:*' formats '(%b)'

setopt PROMPT_SUBST

# Kanso Ink silver username, violet hostname, steel blue path, and gold branch.
PROMPT_INFO='%F{#C5C9C7}%n%F{#A4A7A4}@%F{#938AA9}%m%F{#A4A7A4}:%F{#8BA4B0}%~%f %F{#C4B28A}${vcs_info_msg_0_}%f'

# The $ uses the default foreground color after success and red after a failed command.
PS1="${PROMPT_INFO}"$'\n''%(?.%f.%F{1})$%f '
