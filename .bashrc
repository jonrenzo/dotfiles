#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# User-local binaries (Zen Browser, etc.)
export PATH="$HOME/.local/bin:$PATH"

# Default terminal used by applications that honor $TERMINAL
export TERMINAL=ghostty

# zoxide: smarter cd (z, zi)
eval "$(zoxide init bash)"


# Added by Antigravity CLI installer
export PATH="/home/cpow/.local/bin:$PATH"
