# ~/.bashrc
# Compatible con Ubuntu / Lubuntu / Debian

# ===================================================================
# 0. CONFIGURACIÓN DEL SISTEMA
# ===================================================================

# Cargar la configuración global de Bash si existe
if [ -f /etc/bash.bashrc ]; then
    . /etc/bash.bashrc
fi

# ===================================================================
# 1. BLE.SH
# ===================================================================

# Usar ble.sh si está instalado
if [[ $- == *i* ]] && [ -f "$HOME/.local/share/blesh/ble.sh" ]; then
    source "$HOME/.local/share/blesh/ble.sh" --noattach
fi

# ===================================================================
# 2. PATH
# ===================================================================

# Directorios personales habituales de Ubuntu/Linux
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) PATH="$HOME/.local/bin:$PATH" ;;
esac

case ":$PATH:" in
    *":$HOME/bin:"*) ;;
    *) PATH="$HOME/bin:$PATH" ;;
esac

export PATH

# Descomenta si no quieres que systemctl use paginación automática
# export SYSTEMD_PAGER=

# ===================================================================
# 3. BASHRC.D
# ===================================================================

# Cargar configuraciones adicionales si existen
if [ -d "$HOME/.bashrc.d" ]; then
    for rc in "$HOME/.bashrc.d"/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi

unset rc


# ===================================================================
# 4. CONDA
# ===================================================================

# Inicializar Conda solamente si está instalado
if command -v conda >/dev/null 2>&1; then

    __conda_setup="$(conda 'shell.bash' 'hook' 2>/dev/null)"

    if [ $? -eq 0 ]; then
        eval "$__conda_setup"
    elif [ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ]; then
        . "$HOME/miniconda3/etc/profile.d/conda.sh"
    elif [ -f "$HOME/anaconda3/etc/profile.d/conda.sh" ]; then
        . "$HOME/anaconda3/etc/profile.d/conda.sh"
    fi

    unset __conda_setup

    # Evitar que Conda cambie automáticamente el prompt
    export CONDA_CHANGEPS1=false
fi


# ===================================================================
# 5. PERSONALIZACIÓN DEL PROMPT
# ===================================================================

# Integración de Git para mostrar la rama actual
if [ -f /usr/share/git-core/contrib/completion/git-prompt.sh ]; then
    source /usr/share/git-core/contrib/completion/git-prompt.sh
elif [ -f /usr/share/git-core/git-prompt.sh ]; then
    source /usr/share/git-core/git-prompt.sh
fi

# Colores
c_reset='\[\033[0m\]'
c_user='\[\033[0;32m\]'       # Verde
c_path='\[\033[0;34m\]'       # Azul
c_git='\[\033[0;33m\]'        # Amarillo
c_symbol='\[\033[1;35m\]'     # Magenta brillante
c_conda='\[\033[0;36m\]'      # Cyan

# Si Git no está disponible, evitar errores
if ! type __git_ps1 >/dev/null 2>&1; then
    __git_ps1() { :; }
fi

# Prompt:
# usuario:carpeta (rama-git)
# >
export PS1="${c_user}\u${c_reset}:${c_path}\W${c_reset}${c_git}\$(__git_ps1 ' (%s)')${c_reset}\n${c_symbol}❯ ${c_reset}"


# ===================================================================
# 6. HISTORIAL
# ===================================================================

# Ignorar duplicados y comandos que comiencen por espacio
export HISTCONTROL=ignoreboth

# Tamaño del historial
export HISTSIZE=10000
export HISTFILESIZE=20000

# Añadir al historial en lugar de sobrescribirlo
shopt -s histappend

# Guardar inmediatamente los comandos de varias terminales
PROMPT_COMMAND="history -a${PROMPT_COMMAND:+; $PROMPT_COMMAND}"

# Comandos que no necesitamos guardar
export HISTIGNORE="ls:ll:cd:pwd:exit:clear:history"


# ===================================================================
# 7. NAVEGACIÓN Y COMPORTAMIENTO
# ===================================================================

# Escribir directamente el nombre de un directorio entra en él
shopt -s autocd

# Corrección de errores en nombres de
