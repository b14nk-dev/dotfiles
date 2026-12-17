#======================================
# CUSTOM MONOCHROME ZSH PROMPT
#======================================

autoload -Uz add-zsh-hook
autoload -Uz vcs_info

# Enable Git information
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' check-for-changes true
