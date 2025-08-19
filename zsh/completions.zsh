#!/usr/bin/env zsh
# ═══════════════════════════════════════════════════════════════════════════
#  Custom Completions - FIXED VERSION (No Conflicts)
# ═══════════════════════════════════════════════════════════════════════════

# ╭──────────────────────────────────────────────────────────╮
# │                 Completion System Setup                  │
# ╰──────────────────────────────────────────────────────────╯

# Add custom completion directories
fpath=($HOME/.zsh/completions $fpath)

# Initialize the completion system if not already done
if ! type compinit > /dev/null; then
  autoload -Uz compinit && compinit
fi

# Initialize bash completion compatibility
autoload -U +X bashcompinit && bashcompinit

# ╭──────────────────────────────────────────────────────────╮
# │                  Completion Options                      │
# ╰──────────────────────────────────────────────────────────╯

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'

# Partial completion suggestions
zstyle ':completion:*' list-suffixes
zstyle ':completion:*' expand prefix suffix

# Use menu selection for completions
zstyle ':completion:*' menu select=2

# Colorize completions using LS_COLORS
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# Group completions by type
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%B%F{yellow}── %d ──%f%b'
zstyle ':completion:*:messages' format '%B%F{purple}── %d ──%f%b'
zstyle ':completion:*:warnings' format '%B%F{red}── No matches found ──%f%b'

# Better completion for kill command
zstyle ':completion:*:*:kill:*' menu yes select
zstyle ':completion:*:kill:*' force-list always
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'

# Better SSH/SCP/RSYNC completion
zstyle ':completion:*:(ssh|scp|rsync):*' tag-order 'hosts:-host:host hosts:-domain:domain hosts:-ipaddr:ip\ address *'
zstyle ':completion:*:(scp|rsync):*' group-order users files all-files hosts-domain hosts-host hosts-ipaddr
zstyle ':completion:*:ssh:*' group-order users hosts-domain hosts-host users hosts-ipaddr
zstyle ':completion:*:(ssh|scp|rsync):*:hosts-host' ignored-patterns '*(.|:)*' loopback ip6-loopback localhost ip6-localhost broadcasthost
zstyle ':completion:*:(ssh|scp|rsync):*:hosts-domain' ignored-patterns '<->.<->.<->.<->' '^[-[:alnum:]]##(.[-[:alnum:]]##)##' '*@*'
zstyle ':completion:*:(ssh|scp|rsync):*:hosts-ipaddr' ignored-patterns '^(<->.<->.<->.<->|(|::)([[:xdigit:].]##:(#c,2))##(|%*))' '127.0.0.<->' '255.255.255.255' '::1' 'fe80::*'

# ╭──────────────────────────────────────────────────────────╮
# │                   Docker Completions                     │
# ╰──────────────────────────────────────────────────────────╯

# Docker command completion
if command -v docker &> /dev/null; then
  _docker_completion() {
    local -a subcmds
    subcmds=(
      'build:Build an image from a Dockerfile'
      'run:Run a command in a new container'
      'exec:Run a command in a running container'
      'ps:List containers'
      'images:List images'
      'pull:Pull an image or a repository'
      'push:Push an image or a repository'
      'rm:Remove one or more containers'
      'rmi:Remove one or more images'
      'logs:Fetch the logs of a container'
      'stop:Stop one or more running containers'
      'start:Start one or more stopped containers'
      'restart:Restart one or more containers'
      'compose:Docker Compose commands'
    )
    _describe 'docker commands' subcmds
  }
  compdef _docker_completion docker
fi

# ╭──────────────────────────────────────────────────────────╮
# │                    Git Completions                       │
# ╰──────────────────────────────────────────────────────────╯

# Enhanced git completion
if command -v git &> /dev/null; then
  # Git aliases completion
  _git_aliases() {
    local -a git_aliases
    git_aliases=(${(f)"$(git config --get-regexp alias | sed 's/alias\.\([^ ]*\) .*/\1/')"})
    compadd -a git_aliases
  }
  
  compdef _git_aliases ga
  compdef _git_aliases gc
  compdef _git_aliases gco
  compdef _git_aliases gd
  compdef _git_aliases gp
fi

# ╭──────────────────────────────────────────────────────────╮
# │                 Kubernetes Completions                   │
# ╰──────────────────────────────────────────────────────────╯

# kubectl completion
if command -v kubectl &> /dev/null; then
  source <(kubectl completion zsh)
  
  # Alias completions for kubectl (simplified)
  compdef k=kubectl
fi

# Helm completion
if command -v helm &> /dev/null; then
  source <(helm completion zsh)
fi

# ╭──────────────────────────────────────────────────────────╮
# │                    Node Completions                      │
# ╰──────────────────────────────────────────────────────────╯

# npm completion
if command -v npm &> /dev/null; then
  _npm_completion() {
    local si=$IFS
    compadd -- $(COMP_CWORD=$((CURRENT-1)) \
                 COMP_LINE=$BUFFER \
                 COMP_POINT=0 \
                 npm completion -- "${words[@]}" \
                 2>/dev/null | tr '\n' ' ')
    IFS=$si
  }
  compdef _npm_completion npm
fi

# pnpm completion
if command -v pnpm &> /dev/null; then
  source <(pnpm completion zsh 2>/dev/null || true)
fi

# ╭──────────────────────────────────────────────────────────╮
# │                  Custom Completions                      │
# ╰──────────────────────────────────────────────────────────╯

# Dotfiles management completion
_dotfiles() {
  local -a dotfiles_commands
  dotfiles_commands=(
    'edit:Edit dotfiles'
    'reload:Reload shell configuration'
    'update:Update dotfiles from git'
    'backup:Backup current dotfiles'
    'install:Run installation script'
    'uninstall:Run uninstallation script'
  )
  _describe 'dotfiles commands' dotfiles_commands
}

# Create custom completion for the 'dots' command
dots() {
  case "$1" in
    edit)
      cd "$HOME/dotfiles" && ${EDITOR:-nvim} .
      ;;
    reload)
      source "$HOME/.zshrc"
      echo "Configuration reloaded!"
      ;;
    update)
      cd "$HOME/dotfiles" && git pull
      ;;
    backup)
      cd "$HOME/dotfiles" && ./scripts/backup.sh
      ;;
    install)
      cd "$HOME/dotfiles" && ./install.sh
      ;;
    uninstall)
      cd "$HOME/dotfiles" && ./uninstall.sh
      ;;
    *)
      echo "Usage: dots {edit|reload|update|backup|install|uninstall}"
      ;;
  esac
}
compdef _dotfiles dots

# NOTE: proj is defined as a function in functions.zsh, not here

# ╭──────────────────────────────────────────────────────────╮
# │                  File Type Completions                   │
# ╰──────────────────────────────────────────────────────────╯

# Completions for common file operations
compdef '_files -g "*.ts *.tsx *.js *.jsx"' nvim
compdef '_files -g "*.go"' go
compdef '_files -g "*.py"' python3
compdef '_files -g "*.rb"' ruby
compdef '_files -g "*.rs"' cargo

# Archive extraction completion
compdef '_files -g "*.tar.gz *.tgz *.tar.bz2 *.tbz2 *.tar.xz *.txz *.zip *.rar *.7z"' extract

# ╭──────────────────────────────────────────────────────────╮
# │                   AWS Completions                        │
# ╰──────────────────────────────────────────────────────────╯

# AWS CLI completion
if command -v aws &> /dev/null; then
  if [ -f /opt/homebrew/bin/aws_completer ]; then
    complete -C '/opt/homebrew/bin/aws_completer' aws
  elif [ -f /usr/local/bin/aws_completer ]; then
    complete -C '/usr/local/bin/aws_completer' aws
  fi
fi

# ╭──────────────────────────────────────────────────────────╮
# │              Third-party Tool Completions                │
# ╰──────────────────────────────────────────────────────────╯

# GitHub CLI completion
if command -v gh &> /dev/null; then
  eval "$(gh completion -s zsh)"
fi

# Terraform completion
if command -v terraform &> /dev/null; then
  complete -o nospace -C terraform terraform
fi

# Go completion
if command -v go &> /dev/null; then
  complete -o nospace -C go go
fi

# Bun completion
if command -v bun &> /dev/null && [ -f "$HOME/.bun/_bun" ]; then
  source "$HOME/.bun/_bun"
fi

# ╭──────────────────────────────────────────────────────────╮
# │                    Cache Management                      │
# ╰──────────────────────────────────────────────────────────╯

# Rebuild completion cache daily
if [[ -n "$ZSH_COMPDUMP" ]]; then
  if [[ ! -f "$ZSH_COMPDUMP" || "$ZSH_COMPDUMP" -ot /usr/share/zsh ]] || 
     [[ ! -f "$ZSH_COMPDUMP" || "$ZSH_COMPDUMP" -nt "$(date -v-1d)" ]]; then
    compinit -C
  else
    compinit -C
  fi
else
  compinit -C
fi

# ╭──────────────────────────────────────────────────────────╮
# │               Load Local Completions                     │
# ╰──────────────────────────────────────────────────────────╯

# Load any local custom completions
[ -f "$HOME/.zsh/completions.local.zsh" ] && source "$HOME/.zsh/completions.local.zsh"
