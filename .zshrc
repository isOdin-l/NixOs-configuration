eval "$(starship init zsh)"

bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
export PATH="$HOME/.local/bin:$PATH"
