# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# Local Binaries
export PATH="$HOME/.local/bin:$PATH"

# History
HISTSIZE=50000
SAVEHIST=50000
setopt share_history hist_ignore_all_dups

# Editor and Key Bindings
export EDITOR=nvim
bindkey -v
KEYTIMEOUT=1
bindkey '^?' backward-delete-char

# fzf (Ctrl-R: history, Ctrl-T: files, Alt-C: cd)
source /opt/homebrew/opt/fzf/shell/key-bindings.zsh

# Completion
autoload -Uz compinit && compinit

# Aliases
alias cw='cd ~/Workspace'
alias ll='ls -la'

# Prompt
eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/config.omp.json)"

# Syntax Highlighting
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
