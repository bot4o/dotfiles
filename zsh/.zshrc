# ─────────────────────────────────────────
# PATH
# ─────────────────────────────────────────

export ZSH="$HOME/.oh-my-zsh"
export PATH="$HOME/.emacs.d/bin:$PATH"
export PATH="$HOME/.config/herd-lite/bin:$PATH"
export PATH="$PATH:$HOME/.local/bin"

export PHP_INI_SCAN_DIR="/home/bobbi/.config/herd-lite/bin:$PHP_INI_SCAN_DIR"

# ─────────────────────────────────────────
# OH MY ZSH
# ─────────────────────────────────────────

ZSH_THEME=""
plugins=(git)

zstyle ':omz:update' mode disabled

source "$ZSH/oh-my-zsh.sh"

# ─────────────────────────────────────────
# ZSH CONFIGURATION
# ─────────────────────────────────────────

alias zshconfig="geany ~/.zshrc"
alias ohmyzsh="thunar ~/.oh-my-zsh"
alias vim="nvim"

# Rehash after Pacman updates
zshcache_time="$(date +%s%N)"

autoload -Uz add-zsh-hook

rehash_precmd() {
    if [[ -e /var/cache/zsh/pacman ]]; then
        local paccache_time="$(date -r /var/cache/zsh/pacman +%s%N)"

        if (( zshcache_time < paccache_time )); then
            rehash
            zshcache_time="$paccache_time"
        fi
    fi
}

add-zsh-hook -Uz precmd rehash_precmd

# ─────────────────────────────────────────
# FETCH
# ─────────────────────────────────────────

if [[ -n "$DISPLAY" || -n "$WAYLAND_DISPLAY" ]]; then
    command -v pfetch >/dev/null && pfetch
fi

# ─────────────────────────────────────────
# STARSHIP
# ─────────────────────────────────────────

export STARSHIP_LOG="error"
eval "$(starship init zsh)"

# ─────────────────────────────────────────
# NVM
# ─────────────────────────────────────────

export NVM_DIR="$HOME/.nvm"

[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
[[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"

