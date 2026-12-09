export PATH="$HOME/.local/bin:$PATH"

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_DUPS

autoload -Uz compinit && compinit

alias ls='ls --color=auto'
alias ll='ls -lah'

eval "$(starship init zsh)"

if [[ -o interactive ]]; then
    fetch -l arch
fi

rs() {
    local bin
    bin=$(command -v rstudio || command -v rstudio-bin || find /usr/bin /opt -maxdepth 3 -name 'rstudio*' -type f -executable 2>/dev/null | head -n 1)
    if [[ -z "$bin" ]]; then
        echo "RStudio binary not found"
        return 1
    fi
    nohup "$bin" --ozone-platform-hint=auto --use-gl=angle "$@" >/dev/null 2>&1 &!
}
export ADW_DEBUG_COLOR_SCHEME=prefer-dark
export SAL_USE_VCLPLUGIN=gtk3
export QT_QPA_PLATFORMTHEME=qt5ct


# Added by Antigravity CLI installer
export PATH="/home/shreyas/.local/bin:$PATH"
setopt INTERACTIVE_COMMENTS
