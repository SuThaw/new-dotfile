# ═══════════════════════════════════════════════════════════════════════════
#  Brewfile - Fixed Version (2024 Compatible)
#  Removed deprecated packages and taps
# ═══════════════════════════════════════════════════════════════════════════

# Note: homebrew/bundle and homebrew/services are now part of Homebrew core
# No need to tap them explicitly

# Only add taps that are actually needed
tap "jesseduffield/lazygit"

# ╭──────────────────────────────────────────────────────────╮
# │                      Core Utilities                      │
# ╰──────────────────────────────────────────────────────────╯

brew "coreutils"
brew "findutils"
brew "gnu-sed"
brew "grep"
brew "wget"
brew "curl"
brew "git"
brew "git-delta"        # Better git diffs
brew "gh"               # GitHub CLI
brew "gum"              # Pretty terminal scripts
brew "glow"             # Markdown renderer

# ╭──────────────────────────────────────────────────────────╮
# │                 Terminal & Shell Tools                   │
# ╰──────────────────────────────────────────────────────────╯

brew "tmux"
brew "zsh"
brew "zsh-completions"
brew "starship"         # Cross-shell prompt

# ╭──────────────────────────────────────────────────────────╮
# │                   Modern CLI Tools                       │
# ╰──────────────────────────────────────────────────────────╯

brew "eza"              # Better ls (with icons)
brew "bat"              # Better cat (with syntax highlighting)
brew "fd"               # Better find
brew "ripgrep"          # Better grep
brew "fzf"              # Fuzzy finder
brew "zoxide"           # Better cd (with jumping)
brew "tokei"            # Code statistics
brew "hyperfine"        # Command-line benchmarking
brew "procs"            # Better ps
brew "bottom"           # Better top/htop
brew "dust"             # Better du
brew "duf"              # Better df
brew "broot"            # Better tree

# ╭──────────────────────────────────────────────────────────╮
# │                  File Management & Utils                 │
# ╰──────────────────────────────────────────────────────────╯

brew "tree"
brew "ncdu"             # Disk usage analyzer
brew "jq"               # JSON processor
brew "yq"               # YAML processor
brew "fx"               # JSON viewer

# ╭──────────────────────────────────────────────────────────╮
# │                   Development Tools                      │
# ╰──────────────────────────────────────────────────────────╯

brew "neovim"
brew "direnv"           # Directory-specific environments
brew "watchman"         # File watching service
brew "mkcert"           # Local development certificates
brew "httpie"           # Better curl for APIs
brew "lazygit"          # Terminal UI for git
brew "lazydocker"       # Terminal UI for docker
brew "dive"             # Docker image explorer

# ╭──────────────────────────────────────────────────────────╮
# │                   Programming Languages                  │
# ╰──────────────────────────────────────────────────────────╯

brew "go"
brew "golangci-lint"
# Node.js will be managed via NVM
brew "python@3.12"
brew "pipx"             # Install Python apps in isolated environments
# Rust - uncomment if needed
# brew "rust"

# ╭──────────────────────────────────────────────────────────╮
# │                    Database Tools                        │
# ╰──────────────────────────────────────────────────────────╯

brew "postgresql@16", restart_service: false
brew "mysql", restart_service: false
brew "redis", restart_service: false
brew "sqlite"
brew "pgcli"            # Better PostgreSQL CLI
brew "mycli"            # Better MySQL CLI
brew "litecli"          # Better SQLite CLI

# ╭──────────────────────────────────────────────────────────╮
# │                   Container Tools                        │
# ╰──────────────────────────────────────────────────────────╯

# Docker Desktop will be installed as cask
brew "docker-compose"
brew "docker-credential-helper"
brew "kubectl"
brew "k9s"              # Terminal UI for Kubernetes
brew "helm"             # Kubernetes package manager

# ╭──────────────────────────────────────────────────────────╮
# │                    Network Tools                         │
# ╰──────────────────────────────────────────────────────────╯

brew "nmap"
brew "telnet"
brew "mtr"              # Better traceroute
brew "speedtest-cli"
brew "bandwhich"        # Network utilization

# ╭──────────────────────────────────────────────────────────╮
# │                   System Monitoring                      │
# ╰──────────────────────────────────────────────────────────╯

brew "htop"
brew "btop"             # Better htop
brew "iftop"            # Network monitoring
brew "glances"          # System monitoring

# ╭──────────────────────────────────────────────────────────╮
# │                   Productivity Tools                     │
# ╰──────────────────────────────────────────────────────────╯

brew "tldr"             # Simplified man pages
brew "cheat"            # Interactive cheatsheets
brew "navi"             # Interactive cheatsheet tool
brew "atuin"            # Better shell history

# ╭──────────────────────────────────────────────────────────╮
# │                    macOS Specific                        │
# ╰──────────────────────────────────────────────────────────╯

if OS.mac?
  brew "mas"            # Mac App Store CLI
  brew "trash"          # Move to trash instead of rm
end

# ╭──────────────────────────────────────────────────────────╮
# │                      Applications                        │
# ╰──────────────────────────────────────────────────────────╯

cask "visual-studio-code"
cask "wezterm"
cask "iterm2"            # Alternative terminal
cask "raycast"           # Spotlight replacement
cask "rectangle"         # Window management
cask "alt-tab"           # Better app switcher
cask "docker"            # Docker Desktop
cask "tableplus"         # Database GUI
cask "insomnia"          # API client
cask "firefox"
cask "google-chrome"
cask "slack"
cask "notion"
cask "obsidian"          # Note-taking
# cask "linear"          # Uncomment if you use Linear

# Optional: JetBrains IDEs
# cask "jetbrains-toolbox"

# ╭──────────────────────────────────────────────────────────╮
# │                         Fonts                            │
# ╰──────────────────────────────────────────────────────────╯

cask "font-jetbrains-mono-nerd-font"
cask "font-fira-code-nerd-font"
cask "font-hack-nerd-font"
cask "font-meslo-lg-nerd-font"
cask "font-roboto-mono-nerd-font"

# Note: QuickLook plugins have been mostly deprecated in modern macOS
# due to security restrictions. Most functionality is now built-in.
# Removed: qlmarkdown, qlstephen, qlcolorcode, quicklook-json, qlimagesize, webpquicklook
