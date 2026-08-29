#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
export PATH="$HOME/.local/bin:$PATH"

# Cargar paleta dinámica de Pywal al abrir la terminal
[ -f "$HOME/.cache/wal/sequences" ] && (cat "$HOME/.cache/wal/sequences" &)

# Prompt moderno sincronizado con la paleta activa
PS1='\[\033[01;35m\]\u\[\033[01;34m\]@\h \[\033[01;32m\]\w \[\033[01;36m\]λ \[\033[00m\]'

. "$HOME/.cargo/env"
