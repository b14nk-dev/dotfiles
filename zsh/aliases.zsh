#===================================
# BASIC ALIASES
#===================================

alias c='clear'
alias e='exit'
alias vim='nvim'

# Listing
alias ls="ls -l --color=always"
alias lsa="ls -la --color=always"

# System
alias update="sudo pacman -Syu && yay -Syu"
alias install="sudo pacman -S"
alias add="yay -S"
alias installed='pacman -Q'
alias cleanup='sudo pacman -Sc'
