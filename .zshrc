# ~/.zshrc

# User-local binaries (Zen Browser, etc.)
export PATH="$HOME/.local/bin:$PATH"

# Default terminal used by applications that honor $TERMINAL
export TERMINAL=ghostty

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="half-life"
plugins=(git extract sudo zoxide)
source "$ZSH/oh-my-zsh.sh"

alias ls='ls --color=auto'
alias grep='grep --color=auto'

# Completion styling
zstyle ':completion:*' menu select


# Added by Antigravity CLI installer
export PATH="/home/cpow/.local/bin:$PATH"
export YDOTOOL_SOCKET="/run/user/1000/.ydotool_socket"

source /usr/share/nvm/init-nvm.sh

setopt correct_all
