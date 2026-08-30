# 1. Desactivar el saludo por defecto
set -g fish_greeting ""

# 2. Cargar paleta dinámica de Pywal al abrir la terminal
if test -f "$HOME/.cache/wal/sequences"
    cat "$HOME/.cache/wal/sequences" &
end

# 3. Variables de entorno y PATH
fish_add_path $HOME/.local/bin

# 4. Alias
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias ll='ls -lah'
alias gs='git status'
alias gp='git push'
alias niri-reload='niri msg action load-config-file'

# 5. Colores de sintaxis para comandos
set -g fish_color_normal normal
set -g fish_color_command cyan --bold
set -g fish_color_param brblue
set -g fish_color_keyword magenta
set -g fish_color_quote yellow
set -g fish_color_redirection green
set -g fish_color_end magenta
set -g fish_color_error red
set -g fish_color_autosuggestion 555
set -g fish_color_valid_path --underline
set -g fish_pager_color_prefix cyan --bold
set -g fish_pager_color_completion normal
set -g fish_pager_color_description yellow

# 6. Prompt idéntico al de tu Bashrc (con colores ANSI sincronizados)
function fish_prompt
    # Usuario (\u en magenta)
    set_color magenta --bold
    echo -n (whoami)
    
    # Separador/Host (\h en azul - cambia por " 󰐅 " en rojo si prefieres la pokébola)
    set_color blue --bold
    echo -n " "(prompt_hostname)" "
    
    # Directorio actual (\w en verde)
    set_color green
    echo -n "󰣇 "(prompt_pwd)
    
    # Indicador de shell (λ en cian)
    set_color cyan --bold
    echo -n "   "
    
    # Restaurar color normal para el texto que escribas
    set_color normal
end
