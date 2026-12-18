#======================================
# CUSTOM MONOCHROME ZSH PROMPT
#======================================

autoload -Uz add-zsh-hook
autoload -Uz vcs_info

# Enable Git information
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' check-for-changes true
zstyle ':vcs_info:git:*' stagedstr ' +'
zstyle ':vcs_info:git:*' unstagedstr ' *':
zstyle ':vcs_info:git:*' formats \
	' %F{245}on%f %F{250}%b%f%c%u'

# Execution duration
typeset -g COMMAND_START=-1
typeset -g COMMAND_DURATION=0
typeset -g PROMPT_EXIT=""

# Called before executing a command
function prompt_preexec(){
	COMMAND_START=$SECONDS
}

# Called before displaying each prompt
function prompt_precmd(){
	local last_status=$?
	if (( last_status != 0 )); then
		PROMPT_EXIT="%F{245}✗ ${last_status}%f "
	else
		PROMTP_EXIT=""
	fi

	# Execution duration
	if (( COMMAND_START > 0)); then
		COMMAND_DURATION=$(( SECONDS - COMMAND_START ))
	else
		COMMAND_DURATION=0
	fi

	# Reset command tier
	COMMAND_START=-1

	# Refresh Git information
	vcs_info

	if (( COMMAND_DURATION >= 2 )); then
		RPROMPT="%F{245}took ${COMMAND_DURATION}s%f"
	else
		RPROMPT=""
	fi
}

add-zsh-hook preexec prompt_preexec
add-zsh-hook precmd prompt_precmd

setopt PROMPT_SUBST

PROMPT='${PROMPT_EXIT}%F{245}╭─%f %F{250} %~%f${vcs_info_msg_0_}
%F{245}╰─%f %F{255}❯%f '
