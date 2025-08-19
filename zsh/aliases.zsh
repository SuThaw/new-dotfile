#!/usr/bin/env zsh
# ═══════════════════════════════════════════════════════════════════════════
#  Additional Aliases - Organized by Category
# ═══════════════════════════════════════════════════════════════════════════

# ╭──────────────────────────────────────────────────────────╮
# │                     Tmux Sessions                        │
# ╰──────────────────────────────────────────────────────────╯

# Quick session starters for different contexts
alias tdev='tmux new -s dev -c ~/dev/projects'
alias twork='tmux new -s work -c ~/dev/work'
alias tlearn='tmux new -s learn -c ~/dev/learning'
alias tsand='tmux new -s sandbox -c ~/dev/sandbox'
alias tdot='tmux new -s dotfiles -c ~/dotfiles'

# Quick attach to common sessions
alias tad='tmux attach -t dev'
alias taw='tmux attach -t work'
alias tal='tmux attach -t learn'
alias tas='tmux attach -t sandbox'

# Session management
alias tks='tmux kill-server'
alias tkall='tmux kill-server'

# ╭──────────────────────────────────────────────────────────╮
# │                    Database Clients                      │
# ╰──────────────────────────────────────────────────────────╯

# PostgreSQL
alias pg='pgcli'
alias pglocal='pgcli -h localhost -U postgres'

# MySQL
alias my='mycli'
alias mylocal='mycli -h localhost -u root'

# SQLite
alias sq='litecli'

# Redis
alias redis='redis-cli'

# MongoDB
alias mongo='mongosh'

# ╭──────────────────────────────────────────────────────────╮
# │                    Package Managers                      │
# ╰──────────────────────────────────────────────────────────╯

# Homebrew
alias brewup='brew update && brew upgrade && brew cleanup'
alias brewdeps='brew deps --tree --installed'
alias brewclean='brew cleanup -s && brew doctor'
alias brewlist='brew list --versions'
alias brewsearch='brew search'

# npm shortcuts
alias npg='npm list -g --depth=0'
alias npo='npm outdated'
alias npu='npm update'
alias npc='npm cache clean --force'
alias npaudit='npm audit fix'

# pnpm shortcuts
alias pi='pnpm install'
alias px='pnpm dlx'
alias pex='pnpm exec'

# ╭──────────────────────────────────────────────────────────╮
# │                       Security                           │
# ╰──────────────────────────────────────────────────────────╯

# Generate passwords
alias genpass='openssl rand -base64 32'
alias genpass16='openssl rand -base64 16'
alias genpasshex='openssl rand -hex 32'

# SSH
alias ssh-fingerprint='ssh-keygen -lf'
alias ssh-copy='pbcopy < ~/.ssh/id_rsa.pub'
alias ssh-gen='ssh-keygen -t ed25519 -C'

# GPG
alias gpglist='gpg --list-secret-keys --keyid-format LONG'
alias gpgexport='gpg --armor --export'

# ╭──────────────────────────────────────────────────────────╮
# │                    Quick Navigation                      │
# ╰──────────────────────────────────────────────────────────╯

# Common directories
alias dev='cd ~/dev'
alias proj='cd ~/dev/projects'
alias work='cd ~/dev/work'
alias personal='cd ~/dev/personal'
alias dl='cd ~/Downloads'
alias dt='cd ~/Desktop'
alias docs='cd ~/Documents'

# Config directories
alias config='cd ~/.config'
alias nvimconf='cd ~/.config/nvim'
alias tmuxconf='cd ~/.config/tmux'

# ╭──────────────────────────────────────────────────────────╮
# │                      File Search                         │
# ╰──────────────────────────────────────────────────────────╯

# Find files by name
alias ff='fd --type f --hidden --follow --exclude .git --exclude node_modules'
alias fd='fd --type d --hidden --follow --exclude .git --exclude node_modules'

# Ripgrep shortcuts
alias rg='ripgrep'
alias rgi='rg --ignore-case'
alias rgf='rg --files'
alias rgh='rg --hidden'
alias rgnh='rg --no-heading'

# ╭──────────────────────────────────────────────────────────╮
# │                     Process Management                   │
# ╰──────────────────────────────────────────────────────────╯

# Process viewing
alias psg='ps aux | grep -v grep | grep -i'
alias psf='ps aux | fzf'

# Kill processes
alias killport='function _killport(){ lsof -ti :$1 | xargs kill -9 };_killport'
alias killnode='killall -9 node'

# System monitoring
alias cpu='top -o cpu'
alias mem='top -o mem'
alias disk='df -h'
alias diskusage='ncdu'

# ╭──────────────────────────────────────────────────────────╮
# │                        Services                          │
# ╰──────────────────────────────────────────────────────────╯

# Start services (macOS)
if [[ "$OSTYPE" == "darwin"* ]]; then
  alias startpostgres='brew services start postgresql@16'
  alias stoppostgres='brew services stop postgresql@16'
  alias startmysql='brew services start mysql'
  alias stopmysql='brew services stop mysql'
  alias startredis='brew services start redis'
  alias stopredis='brew services stop redis'
  alias startmongo='brew services start mongodb-community'
  alias stopmongo='brew services stop mongodb-community'
  alias services='brew services list'
fi

# ╭──────────────────────────────────────────────────────────╮
# │                      API Testing                         │
# ╰──────────────────────────────────────────────────────────╯

# HTTPie shortcuts
alias http='http --print=HhBb'
alias https='http --default-scheme=https'
alias download='http --download'

# curl shortcuts
alias curlh='curl -I'  # headers only
alias curljson='curl -H "Content-Type: application/json"'
alias curltime='curl -o /dev/null -s -w "Time: %{time_total}s\n"'

# ╭──────────────────────────────────────────────────────────╮
# │                        Utilities                         │
# ╰──────────────────────────────────────────────────────────╯

# Quick calculations
alias calc='bc -l'

# Date and time
alias now='date +"%Y-%m-%d %H:%M:%S"'
alias nowdate='date +"%Y-%m-%d"'
alias nowtime='date +"%H:%M:%S"'
alias timestamp='date +%s'

# URL encode/decode
alias urlencode='python3 -c "import sys, urllib.parse as ul; print(ul.quote_plus(sys.argv[1]))"'
alias urldecode='python3 -c "import sys, urllib.parse as ul; print(ul.unquote_plus(sys.argv[1]))"'

# JSON
alias jsonformat='python3 -m json.tool'
alias jsonminify='jq -c .'

# Base64
alias b64encode='base64'
alias b64decode='base64 -d'

# Quick HTTP server
alias serve='python3 -m http.server'
alias serve3000='python3 -m http.server 3000'
alias serve8080='python3 -m http.server 8080'

# ╭──────────────────────────────────────────────────────────╮
# │                    Project Templates                     │
# ╰──────────────────────────────────────────────────────────╯

# Quick project starters
alias create-node='npm init -y && npm i -D typescript @types/node ts-node nodemon prettier eslint'
alias create-react='npx create-react-app'
alias create-next='npx create-next-app@latest'
alias create-vite='npm create vite@latest'
alias create-express='npx express-generator'
alias create-nest='npx @nestjs/cli new'
alias create-go='go mod init'

# ╭──────────────────────────────────────────────────────────╮
# │                        Fun Stuff                         │
# ╰──────────────────────────────────────────────────────────╯

# Matrix effect
alias matrix='cmatrix'

# Fortune with cowsay
if command -v fortune &> /dev/null && command -v cowsay &> /dev/null; then
  alias wisdom='fortune | cowsay'
fi

# Rainbow output
if command -v lolcat &> /dev/null; then
  alias rainbow='lolcat'
fi

# ╭──────────────────────────────────────────────────────────╮
# │                    Suffix Aliases                        │
# ╰──────────────────────────────────────────────────────────╯

# Open files with specific applications based on extension
alias -s {ts,tsx,js,jsx,json}=nvim
alias -s {go,py,rb,rs,c,cpp}=nvim
alias -s {md,mdx,txt}=nvim
alias -s {yaml,yml,toml}=nvim
alias -s {html,css,scss}=nvim
alias -s {jpg,jpeg,png,gif}=open
alias -s {pdf,doc,docx}=open
alias -s {mp4,avi,mkv,mov}=open
