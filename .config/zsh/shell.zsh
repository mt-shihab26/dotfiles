# Ensure command hashing is off for mise
unsetopt HASH_CMDS

# Like bash: pass unmatched globs through as-is (e.g. scp host:/path/*.txt)
unsetopt NOMATCH

# Prompt & Theme Setup
typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

# Plugin Manager: Zinit
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [ ! -d "$ZINIT_HOME" ]; then
    mkdir -p "$(dirname $ZINIT_HOME)"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

source "${ZINIT_HOME}/zinit.zsh"

# Prompt
zinit ice depth=1
zinit light romkatv/powerlevel10k

# Extra completion definitions must be on fpath before compinit runs
zinit light zsh-users/zsh-completions

autoload -Uz compinit && compinit
zinit cdreplay -q

# Completion Settings
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# Load Plugins with Zinit
# fzf-tab must load after compinit but before plugins that wrap widgets
zinit light Aloxaf/fzf-tab
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting
zinit snippet OMZP::sudo
zinit snippet OMZP::command-not-found

# History Settings
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_find_no_dups

# Immediately add a trailing slash when completing symlinks to directories
# (inputrc: set mark-symlinked-directories on)
setopt AUTO_PARAM_SLASH
