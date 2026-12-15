HISTSIZE=50000
SAVEHIST=50000
# Share history between all Zsh sessions.
setopt SHARE_HISTORY

# Load history search functions
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search

# Register as widgets
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

# Bind to Arrow Up and Arrow Down keys
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search

# Zsh autosuggestions
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
# Zsh completion system
autoload -Uz compinit && compinit

# Expand path
export PATH="$PATH:$HOME/.local/bin:$HOME/.krew/bin:$HOME/go/bin"

# Configure starship
eval "$(starship init zsh)"
export STARSHIP_CONFIG=~/.config/starship/starship.toml

# Config directory k9s
export XDG_CONFIG_HOME=~/.config

# Load kubectl completion
if command -v kubectl &> /dev/null; then
    source <(kubectl completion zsh)
fi

# gardenctl setup
unset TERM_SESSION_ID
if (( $+commands[gardenctl] )); then
      source <(gardenctl rc zsh -p gctl)
fi

# Aliases
alias gkeauth='gcloud container clusters get-credentials'
alias kx='kubectx'
alias k='kubectl'
alias brewskip='HOMEBREW_NO_AUTO_UPDATE=1 brew'
alias gt='gardenctl target'
