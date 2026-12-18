#===============================
# ZSH OPTIONS
#===============================

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

mkdir -p "${HISTFILE:h}"

setopt APPEND_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_SAVE_NO_DUPS
setopt SHARE_HISTORY
setopt EXTENDED_HISTORY
setopt INC_APPEND_HISTORY

# Navigation
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt PUSHD_SILENT

# Completion
autoload -Uz compinit
compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' verbose yes

zstyle ':completion:*' list-colors ''
zstyle ':completion:*' squeeze-slashes true

# Better interactive behavior
setopt INTERACTIVE_COMMENTS
setopt NO_BEEP
setopt NO_CORRECT
setopt EXTENDED_GLOB
setopt PROMPT_SUBST

# Allow Ctrl+W to delete path components
WORDCHARS=${WORDCHARS//\/}

#=============================
# FZF APPEARANCE
#============================
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

export FZF_DEFAULT_OPTS="
--height=60%
--layout=reverse
--border=rounded
--info=inline
--prompt='❯ '
--pointer='▶'
--marker='✓'
--color=fg:#BBBBBB,bg:#090909
--color=hl:#9DB7D1,fg+:#FFFFFF,bg+:#181818
--color=hl+:#9DB7D1,info:#888888
--color=prompt:#BBBBBB,pointer:#9DBFA7
--color=marker:#9DBFA7,pointer:#555555
--color=spinner:#D4B782,pointer:#888888
"

# Zoxide
eval "$(zoxide init zsh --cmd cd)"
