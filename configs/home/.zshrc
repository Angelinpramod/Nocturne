# =============================================================================
# PROJECT NOCTURNE - ZSH CONFIGURATION
# =============================================================================

# --- History Configuration ---
HISTFILE=~/.zhistory
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory

# --- Aliases ---
# Making terminal navigation faster and colored
alias ls='ls --color=auto'
alias ll='ls -lA --color=auto'
alias grep='grep --color=auto'
alias update='sudo pacman -Syu'
alias c='clear'

# --- Autocompletion ---
# Enables the tab-completion menu
autoload -Uz compinit
compinit

# --- Starship Prompt ---
# The engine for the luxury minimal cyber-noir prompt
eval "$(starship init zsh)"
