#===================================
# BASIC ALIASES
#===================================

# Fuzzy file search and open
function vf(){
	local file
	file=$(fd --type f --hidden --exclude .git | fzf) || return
	${EDITOR:-nvim} "$file"
}

# Search project files by content
function rgf(){
	rg --line-number --column --no-heading . | fzf
}

alias cls='clear'
alias vim='nvim'
alias reload="source ~/.zshrc"

# Listing
alias ls="ls -l --color=always"
alias lsa="ls -la --color=always"

# System
alias update="sudo pacman -Syu && yay -Syu"
alias install="sudo pacman -S --needed --noconfirm"
alias add="yay -S --needed --noconfirm"
alias installed='pacman -Q'
alias cleanup='sudo pacman -Sc'
