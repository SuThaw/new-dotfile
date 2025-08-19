# ═══════════════════════════════════════════════════════════════════════════
#  Enhanced Zsh Configuration
#  Optimized for: TypeScript, Node.js, Go, and Full-Stack Development
# ═══════════════════════════════════════════════════════════════════════════

# ╭──────────────────────────────────────────────────────────╮
# │                    Performance Profiling                 │
# ╰──────────────────────────────────────────────────────────╯
# Uncomment to profile zsh startup time
# zmodload zsh/zprof

# ╭──────────────────────────────────────────────────────────╮
# │                      Initial Setup                       │
# ╰──────────────────────────────────────────────────────────╯

# Set Zsh directory
export ZSH_DIR="$HOME/.zsh"
export DOTFILES="$HOME/dotfiles"

# Ensure path arrays do not contain duplicates
typeset -U path cdpath fpath manpath

# ╭──────────────────────────────────────────────────────────╮
# │                    Zsh Core Settings                     │
# ╰──────────────────────────────────────────────────────────╯

# History configuration
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

# History options
setopt EXTENDED_HISTORY          # Write the history file in the ':start:elapsed;command' format
setopt INC_APPEND_HISTORY        # Write to the history file immediately, not when the shell exits
setopt SHARE_HISTORY             # Share history between all sessions
setopt HIST_EXPIRE_DUPS_FIRST    # Expire a duplicate event first when trimming history
setopt HIST_IGNORE_DUPS          # Do not record an event that was just recorded again
setopt HIST_IGNORE_ALL_DUPS      # Delete an old recorded event if a new event is a duplicate
setopt HIST_FIND_NO_DUPS         # Do not display a previously found event
setopt HIST_IGNORE_SPACE         # Do not record an event starting with a space
setopt HIST_SAVE_NO_DUPS         # Do not write a duplicate event to the history file
setopt HIST_VERIFY               # Do not execute immediately upon history expansion
setopt HIST_REDUCE_BLANKS        # Remove extra blanks from commands added to history

# Directory options
setopt AUTO_CD                   # Auto cd into directory by typing directory name
setopt AUTO_PUSHD                # Push the current directory visited on the stack
setopt PUSHD_IGNORE_DUPS         # Do not store duplicates in the stack
setopt PUSHD_SILENT              # Do not print the directory stack after pushd or popd
setopt PUSHD_TO_HOME             # Push to home directory when no argument is given
setopt CDABLE_VARS               # Change directory to a path stored in a variable
setopt EXTENDED_GLOB             # Use extended globbing syntax
setopt GLOB_DOTS                 # Include dotfiles in globbing

# Completion options
setopt ALWAYS_TO_END             # Move cursor to the end of a completed word
setopt AUTO_LIST                 # Automatically list choices on ambiguous completion
setopt AUTO_MENU                 # Show completion menu on a successive tab press
setopt AUTO_PARAM_SLASH          # Add a trailing slash for directory completions
setopt COMPLETE_IN_WORD          # Complete from both ends of a word
setopt MENU_COMPLETE             # Cycle through completions with Tab
setopt HASH_LIST_ALL             # Hash entire command path before completion
setopt COMPLETE_ALIASES          # Complete aliases

# Correction options
setopt CORRECT                   # Correct commands
setopt CORRECT_ALL               # Correct all arguments

# Other useful options
setopt INTERACTIVE_COMMENTS      # Allow comments in interactive mode
setopt NO_BEEP                   # No beeping
setopt NO_FLOW_CONTROL           # Disable start/stop characters in shell editor
setopt LONG_LIST_JOBS            # List jobs in the long format by default
setopt NOTIFY                    # Report status of background jobs immediately
setopt NUMERIC_GLOB_SORT         # Sort filenames numerically when it makes sense
setopt PROMPT_SUBST              # Enable parameter expansion in prompts
setopt RC_EXPAND_PARAM           # Array parameter expansion

# ╭──────────────────────────────────────────────────────────╮
# │                      Path Setup                          │
# ╰──────────────────────────────────────────────────────────╯

# Homebrew
if [[ -f "/opt/homebrew/bin/brew" ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -f "/usr/local/bin/brew" ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# Local binaries
export PATH="$HOME/.local/bin:$PATH"

# Go
export GOPATH="$HOME/go"
export GOBIN="$GOPATH/bin"
export PATH="$GOBIN:$PATH"

# Rust
export PATH="$HOME/.cargo/bin:$PATH"

# Bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
export PATH="$PNPM_HOME:$PATH"

# ╭──────────────────────────────────────────────────────────╮
# │                  Environment Variables                   │
# ╰──────────────────────────────────────────────────────────╯

# Editor
export EDITOR='nvim'
export VISUAL='nvim'
export PAGER='less'

# Language
export LANG='en_US.UTF-8'
export LC_ALL='en_US.UTF-8'

# Terminal
export TERM='xterm-256color'
export COLORTERM='truecolor'

# Less configuration
export LESS='-F -g -i -M -R -S -w -X -z-4'
export LESS_TERMCAP_mb=$'\E[1;31m'     # Begin blink
export LESS_TERMCAP_md=$'\E[1;36m'     # Begin bold
export LESS_TERMCAP_me=$'\E[0m'        # Reset bold/blink
export LESS_TERMCAP_se=$'\E[0m'        # Reset reverse video
export LESS_TERMCAP_so=$'\E[01;44;33m' # Begin reverse video
export LESS_TERMCAP_ue=$'\E[0m'        # Reset underline
export LESS_TERMCAP_us=$'\E[1;32m'     # Begin underline

# Man pages
export MANPAGER="sh -c 'col -bx | bat -l man -p'"

# FZF configuration
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
export FZF_DEFAULT_OPTS='
  --height 60%
  --layout=reverse
  --border=rounded
  --inline-info
  --preview-window=right:60%:wrap
  --bind="ctrl-/:toggle-preview"
  --bind="ctrl-y:execute-silent(echo {} | pbcopy)+abort"
  --bind="ctrl-e:execute(echo {} | xargs -o nvim)"
  --color=dark
  --color=fg:-1,bg:-1,hl:#c678dd,fg+:#ffffff,bg+:#4b5263,hl+:#d858fe
  --color=info:#98c379,prompt:#61afef,pointer:#be5046,marker:#e5c07b,spinner:#61afef,header:#61afef
'

# FZF preview options for different file types
export FZF_CTRL_T_OPTS="
  --preview 'if [ -d {} ]; then
    eza --tree --level=2 --color=always {} | head -200
  else
    bat --style=numbers --color=always --line-range=:500 {}
  fi'
"

export FZF_ALT_C_OPTS="
  --preview 'eza --tree --level=2 --color=always {} | head -200'
"

# ripgrep configuration
export RIPGREP_CONFIG_PATH="$HOME/.ripgreprc"

# bat configuration
export BAT_THEME="Catppuccin-mocha"

# ╭──────────────────────────────────────────────────────────╮
# │                     Node.js / NVM                        │
# ╰──────────────────────────────────────────────────────────╯

export NVM_DIR="$HOME/.nvm"
export NVM_LAZY_LOAD=true
export NVM_COMPLETION=true

# Lazy load NVM for faster startup
nvm() {
  unset -f nvm node npm npx
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
  nvm "$@"
}

node() {
  unset -f nvm node npm npx
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  node "$@"
}

npm() {
  unset -f nvm node npm npx
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  npm "$@"
}

npx() {
  unset -f nvm node npm npx
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  npx "$@"
}

# ╭──────────────────────────────────────────────────────────╮
# │                       Completions                        │
# ╰──────────────────────────────────────────────────────────╯

# Initialize completions
autoload -Uz compinit
if [[ -n ${ZDOTDIR}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu select
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' ignored-patterns '*?.pyc' '__pycache__'
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:messages' format ' %F{purple} -- %d --%f'
zstyle ':completion:*:warnings' format ' %F{red}-- no matches found --%f'

# Cache completions
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$ZSH_DIR/.zcompcache"

# ╭──────────────────────────────────────────────────────────╮
# │                        Key Bindings                      │
# ╰──────────────────────────────────────────────────────────╯

# Use emacs key bindings
bindkey -e

# History search
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^P' history-substring-search-up
bindkey '^N' history-substring-search-down

# Edit command in editor
autoload -z edit-command-line
zle -N edit-command-line
bindkey "^X^E" edit-command-line

# Better word navigation
bindkey "^[[1;5C" forward-word   # Ctrl+Right
bindkey "^[[1;5D" backward-word  # Ctrl+Left
bindkey '^[[H' beginning-of-line # Home
bindkey '^[[F' end-of-line       # End

# ╭──────────────────────────────────────────────────────────╮
# │                         Aliases                          │
# ╰──────────────────────────────────────────────────────────╯

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ~='cd ~'
alias -- -='cd -'

# Directory listing (using eza)
if command -v eza &> /dev/null; then
  alias ls='eza --icons --group-directories-first'
  alias l='eza -la --icons --group-directories-first'
  alias ll='eza -l --icons --group-directories-first'
  alias la='eza -a --icons --group-directories-first'
  alias lt='eza --tree --level=2 --icons'
  alias lta='eza --tree --level=2 --icons -a'
else
  alias l='ls -lah'
  alias ll='ls -lh'
  alias la='ls -lAh'
fi

# File operations
alias cp='cp -iv'
alias mv='mv -iv'
alias rm='rm -iv'
alias mkdir='mkdir -pv'

# Modern replacements
command -v bat &> /dev/null && alias cat='bat'
command -v btop &> /dev/null && alias top='btop'
command -v htop &> /dev/null && alias htop='htop'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

# Git aliases
alias g='git'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit'
alias gcm='git commit -m'
alias gca='git commit --amend'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gd='git diff'
alias gds='git diff --staged'
alias gf='git fetch'
alias gp='git push'
alias gpf='git push --force-with-lease'
alias gpl='git pull'
alias gpr='git pull --rebase'
alias gs='git status -sb'
alias gst='git status'
alias gl='git log --oneline --graph --decorate'
alias gla='git log --oneline --graph --decorate --all'
alias gb='git branch'
alias gba='git branch -a'
alias gbd='git branch -d'
alias gbD='git branch -D'
alias gr='git remote'
alias grv='git remote -v'
alias gm='git merge'
alias gms='git merge --squash'
alias grb='git rebase'
alias grbi='git rebase -i'
alias grbc='git rebase --continue'
alias grba='git rebase --abort'
alias grs='git reset'
alias grsh='git reset --hard'
alias gcp='git cherry-pick'
alias gsta='git stash'
alias gstp='git stash pop'
alias gstl='git stash list'
alias gcleanf='git clean -fd'

# Lazy Git
alias lg='lazygit'
alias ld='lazydocker'

# Docker aliases
alias d='docker'
alias dc='docker-compose'
alias dps='docker ps'
alias dpsa='docker ps -a'
alias di='docker images'
alias dex='docker exec -it'
alias dlog='docker logs'
alias dstop='docker stop $(docker ps -q)'
alias dprune='docker system prune -a'

# Kubernetes aliases
alias k='kubectl'
alias kgp='kubectl get pods'
alias kgs='kubectl get services'
alias kgd='kubectl get deployments'
alias kdp='kubectl describe pod'
alias kds='kubectl describe service'
alias kdd='kubectl describe deployment'
alias kaf='kubectl apply -f'
alias kdel='kubectl delete'
alias klog='kubectl logs'
alias kex='kubectl exec -it'

# Node.js/npm/yarn/pnpm/bun
alias ni='npm install'
alias nid='npm install --save-dev'
alias nig='npm install -g'
alias nr='npm run'
alias nrs='npm run start'
alias nrd='npm run dev'
alias nrb='npm run build'
alias nrt='npm run test'
alias nrw='npm run watch'

alias y='yarn'
alias ya='yarn add'
alias yad='yarn add --dev'
alias yr='yarn run'
alias yd='yarn dev'
alias yb='yarn build'
alias yt='yarn test'

alias p='pnpm'
alias pa='pnpm add'
alias pad='pnpm add --save-dev'
alias pr='pnpm run'
alias pd='pnpm dev'
alias pb='pnpm build'
alias pt='pnpm test'

alias b='bun'
alias ba='bun add'
alias bad='bun add --dev'
alias br='bun run'
alias bd='bun dev'
alias bb='bun build'
alias bt='bun test'
alias bx='bunx'

# TypeScript
alias tsc='npx tsc'
alias tsn='npx ts-node'
alias tsx='npx tsx'

# Go
alias gor='go run'
alias gob='go build'
alias got='go test'
alias gog='go get'
alias gom='go mod'
alias gomt='go mod tidy'
alias gomv='go mod vendor'
alias gof='go fmt ./...'
alias gov='go vet ./...'
alias gol='golangci-lint run'

# Python
alias py='python3'
alias pip='pip3'
alias venv='python3 -m venv'
alias activate='source venv/bin/activate'

# tmux
alias t='tmux'
alias ta='tmux attach'
alias tls='tmux ls'
alias tn='tmux new -s'
alias tk='tmux kill-session -t'

# Neovim
alias v='nvim'
alias vi='nvim'
alias vim='nvim'
alias nv='nvim'

# System
alias reload='source ~/.zshrc'
alias zshrc='${EDITOR} ~/.zshrc'
alias dotfiles='cd $DOTFILES'
alias path='echo -e ${PATH//:/\\n}'
alias ports='lsof -PiTCP -sTCP:LISTEN'

# Quick edit configs
alias ez='${EDITOR} ~/.zshrc'
alias et='${EDITOR} ~/.config/tmux/tmux.conf'
alias en='${EDITOR} ~/.config/nvim/init.lua'
alias es='${EDITOR} ~/.config/starship.toml'
alias eg='${EDITOR} ~/.gitconfig'

# Network
alias ip='curl -s http://checkip.amazonaws.com'
alias localip='ipconfig getifaddr en0'
alias ips="ifconfig -a | grep -o 'inet6\? \(addr:\)\?\s\?\(\(\([0-9]\+\.\)\{3\}[0-9]\+\)\|[a-fA-F0-9:]\+\)' | awk '{ sub(/inet6? (addr:)? ?/, \"\"); print }'"

# macOS specific
if [[ "$OSTYPE" == "darwin"* ]]; then
  alias showfiles='defaults write com.apple.finder AppleShowAllFiles YES; killall Finder'
  alias hidefiles='defaults write com.apple.finder AppleShowAllFiles NO; killall Finder'
  alias cleanup="find . -type f -name '*.DS_Store' -ls -delete"
  alias emptytrash='sudo rm -rfv /Volumes/*/.Trashes; sudo rm -rfv ~/.Trash; sudo rm -rfv /private/var/log/asl/*.asl'
  alias flushdns='sudo dscacheutil -flushcache && sudo killall -HUP mDNSResponder'
  alias update='sudo softwareupdate -i -a; brew update; brew upgrade; brew cleanup'
fi

# ╭──────────────────────────────────────────────────────────╮
# │                        Functions                         │
# ╰──────────────────────────────────────────────────────────╯

# Create directory and cd into it
mcd() {
  mkdir -p "$1" && cd "$1"
}

# Project navigation using fzf
proj() {
  local dir
  dir=$(find ~/dev ~/projects ~/work -mindepth 1 -maxdepth 2 -type d 2>/dev/null | fzf --preview 'eza --tree --level=2 --color=always {} | head -200')
  [ -n "$dir" ] && cd "$dir"
}

# Git branch cleanup
gclean() {
  git branch --merged | grep -v "\*\|main\|master\|develop" | xargs -n 1 git branch -d
}

# Find and replace in current directory
findreplace() {
  if [ $# -ne 2 ]; then
    echo "Usage: findreplace 'find_text' 'replace_text'"
    return 1
  fi
  rg -l "$1" | xargs sed -i '' "s/$1/$2/g"
}

# Extract archives
extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.bz2)   tar xjf "$1"     ;;
      *.tar.gz)    tar xzf "$1"     ;;
      *.bz2)       bunzip2 "$1"     ;;
      *.rar)       unrar e "$1"     ;;
      *.gz)        gunzip "$1"      ;;
      *.tar)       tar xf "$1"      ;;
      *.tbz2)      tar xjf "$1"     ;;
      *.tgz)       tar xzf "$1"     ;;
      *.zip)       unzip "$1"       ;;
      *.Z)         uncompress "$1"  ;;
      *.7z)        7z x "$1"        ;;
      *)           echo "'$1' cannot be extracted" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# Backup file with timestamp
backup() {
  if [ -f "$1" ]; then
    cp "$1" "$1.backup.$(date +%Y%m%d_%H%M%S)"
    echo "Backup created: $1.backup.$(date +%Y%m%d_%H%M%S)"
  else
    echo "File '$1' not found"
  fi
}

# Quick git commit
qc() {
  git add -A && git commit -m "${1:-Quick commit}" && git push
}

# Weather
weather() {
  curl -s "wttr.in/${1:-Singapore}?format=3"
}

# Cheatsheet
cheat() {
  curl -s "cheat.sh/$1"
}

# tmux session manager with fzf
tm() {
  [[ -n "$TMUX" ]] && change="switch-client" || change="attach-session"
  if [ $1 ]; then
    tmux $change -t "$1" 2>/dev/null || (tmux new-session -d -s $1 && tmux $change -t "$1")
  else
    session=$(tmux list-sessions -F "#{session_name}" 2>/dev/null | fzf --height 40% --reverse)
    tmux $change -t "$session" || echo "No session selected"
  fi
}

# Kill tmux sessions with fzf
tmk() {
  local sessions
  sessions=$(tmux ls | fzf --multi --height 40% --reverse)
  local i
  for i in "${(f)sessions}"; do
    [[ $i =~ '([^:]*):.*' ]] && {
      echo "Killing session $match[1]"
      tmux kill-session -t "$match[1]"
    }
  done
}

# Node version switcher using fzf
nvs() {
  local version
  version=$(nvm list | fzf --height 40% --reverse | awk '{print $1}')
  [ -n "$version" ] && nvm use "$version"
}

# Docker container shell
dsh() {
  local container
  container=$(docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}" | fzf --header-lines=1 --height 40% --reverse | awk '{print $1}')
  [ -n "$container" ] && docker exec -it "$container" /bin/sh
}

# Search and open file in editor
fe() {
  local file
  file=$(fzf --preview 'bat --style=numbers --color=always --line-range=:500 {}')
  [ -n "$file" ] && ${EDITOR} "$file"
}

# cd to git root
cdg() {
  local root
  root=$(git rev-parse --show-toplevel 2>/dev/null)
  [ -n "$root" ] && cd "$root" || echo "Not in a git repository"
}

# ╭──────────────────────────────────────────────────────────╮
# │                    Load Additional Files                 │
# ╰──────────────────────────────────────────────────────────╯

# Load additional zsh files
for file in "$ZSH_DIR"/*.zsh; do
  [ -f "$file" ] && source "$file"
done

# Load local overrides if exists
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

# ╭──────────────────────────────────────────────────────────╮
# │                        Plugins                           │
# ╰──────────────────────────────────────────────────────────╯

# Load zsh-autosuggestions
if [ -f "$ZSH_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
  source "$ZSH_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh"
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
  ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
fi

# Load zsh-completions
if [ -d "$ZSH_DIR/zsh-completions/src" ]; then
  fpath=("$ZSH_DIR/zsh-completions/src" $fpath)
fi

# Load zsh-history-substring-search
if [ -f "$ZSH_DIR/zsh-history-substring-search/zsh-history-substring-search.zsh" ]; then
  source "$ZSH_DIR/zsh-history-substring-search/zsh-history-substring-search.zsh"
fi

# Load zsh-syntax-highlighting (must be last)
if [ -f "$ZSH_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
  source "$ZSH_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# ╭──────────────────────────────────────────────────────────╮
# │                    Tool Integrations                     │
# ╰──────────────────────────────────────────────────────────╯

# FZF
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Zoxide (better cd)
command -v zoxide &> /dev/null && eval "$(zoxide init zsh)"

# direnv
command -v direnv &> /dev/null && eval "$(direnv hook zsh)"

# Atuin (better history)
command -v atuin &> /dev/null && eval "$(atuin init zsh)"

# ╭──────────────────────────────────────────────────────────╮
# │                      Starship Prompt                     │
# ╰──────────────────────────────────────────────────────────╯

# Initialize Starship (must be at the end)
command -v starship &> /dev/null && eval "$(starship init zsh)"

# ╭──────────────────────────────────────────────────────────╮
# │                         Welcome                          │
# ╰──────────────────────────────────────────────────────────╯

# Display system info on shell start (optional)
if command -v fastfetch &> /dev/null; then
  fastfetch
elif command -v neofetch &> /dev/null; then
  neofetch
fi

# Performance profiling (uncomment to see startup time breakdown)
# zprof

# bun completions
[ -s "/Users/thawlh/.bun/_bun" ] && source "/Users/thawlh/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
