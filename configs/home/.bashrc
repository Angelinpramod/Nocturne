# --- TACTICAL TERMINAL MACROS ---

# 1. Navigation & Safety
alias ..='cd ..'
alias ...='cd ../..'
alias ll='ls -la --color=auto'       # Shows hidden files in list format
alias cp='cp -i'                     # Asks before overwriting a file
alias rm='rm -i'                     # Asks before deleting a file

# 2. System Diagnostics
alias syscheck='echo "--- SYSTEM TELEMETRY ---" && free -h && echo "" && df -h /'
alias cls='clear && echo "=== MATRIX FLUSHED ==="'

# 3. Fast Blueprint Editing (No more typing long paths!)
alias conf-hypr='nano ~/.config/hypr/hyprland.lua'
alias conf-bar='nano ~/.config/waybar/config'
alias conf-lock='nano ~/.config/hypr/hyprlock.conf'

# 4. Power State Controls
alias lock='hyprlock'
alias off='poweroff'#

# --- SMART TERMINAL INTELLIGENCE ---
# Auto-correct minor typos and case sensitivity when using 'cd'
shopt -s cdspell

# Make the TAB key ignore uppercase/lowercase when auto-completing
bind "set completion-ignore-case on"

# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
