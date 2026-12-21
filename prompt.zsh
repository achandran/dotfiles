# Shared prompt: sourced by ~/.zshrc and by the Claude Code status line
# (~/.claude/settings.json), so both render the same info line.

# Load version control information
autoload -Uz vcs_info
precmd() { vcs_info }
# Format the vcs_info_msg_0_ variable
zstyle ':vcs_info:git:*' formats '(%b)'

setopt PROMPT_SUBST

# Kanso Pearl ink username (pearlBlack0), violet hostname, blue path, and yellow branch.
PROMPT_INFO='%F{#22262D}%n%F{#6D6D69}@%F{#624C83}%m%F{#6D6D69}:%F{#4D699B}%~%f %F{#77713F}${vcs_info_msg_0_}%f'

# The $ uses the default foreground color after success and red after a failed command.
PS1="${PROMPT_INFO}"$'\n''%(?.%f.%F{1})$%f '
