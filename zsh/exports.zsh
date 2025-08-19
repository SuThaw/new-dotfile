#!/usr/bin/env zsh
# ═══════════════════════════════════════════════════════════════════════════
#  Additional Environment Variables and Exports
# ═══════════════════════════════════════════════════════════════════════════

# ╭──────────────────────────────────────────────────────────╮
# │                   Development Tools                      │
# ╰──────────────────────────────────────────────────────────╯

# Rust
export CARGO_HOME="$HOME/.cargo"
export RUSTUP_HOME="$HOME/.rustup"

# Python
export PYTHONDONTWRITEBYTECODE=1  # Prevent Python from writing pyc files
export PYTHONUNBUFFERED=1         # Force Python stdout and stderr to be unbuffered
export PIPENV_VENV_IN_PROJECT=1   # Create virtualenv in project directory
export POETRY_VIRTUALENVS_IN_PROJECT=true

# Java
export JAVA_HOME=$(/usr/libexec/java_home 2>/dev/null || echo "")

# Android (if doing React Native)
export ANDROID_HOME="$HOME/Library/Android/sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export PATH="$PATH:$ANDROID_HOME/emulator"
export PATH="$PATH:$ANDROID_HOME/tools"
export PATH="$PATH:$ANDROID_HOME/tools/bin"
export PATH="$PATH:$ANDROID_HOME/platform-tools"

# Flutter
export FLUTTER_HOME="$HOME/flutter"
export PATH="$PATH:$FLUTTER_HOME/bin"

# ╭──────────────────────────────────────────────────────────╮
# │                    Cloud Providers                       │
# ╰──────────────────────────────────────────────────────────╯

# AWS
export AWS_PAGER=""  # Disable pager for AWS CLI
export AWS_REGION="${AWS_REGION:-us-east-1}"

# Google Cloud
export CLOUDSDK_PYTHON="/usr/bin/python3"

# ╭──────────────────────────────────────────────────────────╮
# │                 Build Tools & Compilers                  │
# ╰──────────────────────────────────────────────────────────╯

# Make
export MAKEFLAGS="-j$(sysctl -n hw.ncpu 2>/dev/null || nproc)"

# CMake
export CMAKE_EXPORT_COMPILE_COMMANDS=ON

# pkg-config
export PKG_CONFIG_PATH="/usr/local/lib/pkgconfig:/opt/homebrew/lib/pkgconfig:$PKG_CONFIG_PATH"

# ╭──────────────────────────────────────────────────────────╮
# │                    Security & Privacy                    │
# ╰──────────────────────────────────────────────────────────╯

# GPG
export GPG_TTY=$(tty)

# SSH
export SSH_KEY_PATH="$HOME/.ssh/id_ed25519"

# OpenSSL
export OPENSSL_DIR="/opt/homebrew/opt/openssl@3"
export LDFLAGS="-L$OPENSSL_DIR/lib"
export CPPFLAGS="-I$OPENSSL_DIR/include"

# ╭──────────────────────────────────────────────────────────╮
# │                  Application Settings                    │
# ╰──────────────────────────────────────────────────────────╯

# Docker
export DOCKER_BUILDKIT=1
export COMPOSE_DOCKER_CLI_BUILD=1
export BUILDKIT_PROGRESS=plain

# Kubernetes
export KUBECONFIG="$HOME/.kube/config"
export KUBE_EDITOR="nvim"

# Terraform
export TF_PLUGIN_CACHE_DIR="$HOME/.terraform.d/plugin-cache"
export TF_CLI_ARGS_plan="-parallelism=30"
export TF_CLI_ARGS_apply="-parallelism=30"

# Ansible
export ANSIBLE_HOST_KEY_CHECKING=False
export ANSIBLE_RETRY_FILES_ENABLED=False

# ╭──────────────────────────────────────────────────────────╮
# │                 Language Server Protocol                 │
# ╰──────────────────────────────────────────────────────────╯

# LSP Servers
export LSP_USE_PLISTS=true

# ╭──────────────────────────────────────────────────────────╮
# │                      Performance                         │
# ╰──────────────────────────────────────────────────────────╯

# Node.js
export NODE_OPTIONS="--max-old-space-size=4096"
export NODE_ENV="${NODE_ENV:-development}"

# Parallel processing
export PARALLEL_JOBS=$(sysctl -n hw.ncpu 2>/dev/null || nproc)

# ╭──────────────────────────────────────────────────────────╮
# │                       Debugging                          │
# ╰──────────────────────────────────────────────────────────╯

# Debug mode (uncomment to enable)
# export DEBUG=*
# export VERBOSE=1

# Node.js debugging
export NODE_INSPECT_RESUME_ON_START=1

# ╭──────────────────────────────────────────────────────────╮
# │                        Locale                            │
# ╰──────────────────────────────────────────────────────────╯

export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"
export LC_CTYPE="en_US.UTF-8"
export LC_MESSAGES="en_US.UTF-8"
export LC_COLLATE="en_US.UTF-8"

# ╭──────────────────────────────────────────────────────────╮
# │                    XDG Base Directory                    │
# ╰──────────────────────────────────────────────────────────╯

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

# ╭──────────────────────────────────────────────────────────╮
# │                     Custom Paths                         │
# ╰──────────────────────────────────────────────────────────╯

# Add custom scripts to PATH
export PATH="$HOME/dotfiles/scripts:$PATH"
export PATH="$HOME/.local/scripts:$PATH"

# Development tools
export PATH="/opt/homebrew/opt/curl/bin:$PATH"
export PATH="/opt/homebrew/opt/sqlite/bin:$PATH"
export PATH="/opt/homebrew/opt/openssl@3/bin:$PATH"

# ╭──────────────────────────────────────────────────────────╮
# │                  Productivity Tools                      │
# ╰──────────────────────────────────────────────────────────╯

# Taskwarrior
export TASKDATA="$HOME/.task"
export TASKRC="$HOME/.taskrc"

# Timewarrior
export TIMEWARRIORDB="$HOME/.timewarrior"

# ╭──────────────────────────────────────────────────────────╮
# │                       Homebrew                           │
# ╰──────────────────────────────────────────────────────────╯

# Homebrew settings
export HOMEBREW_NO_ANALYTICS=1
export HOMEBREW_NO_AUTO_UPDATE=1
export HOMEBREW_BUNDLE_FILE="$HOME/dotfiles/Brewfile"

# ╭──────────────────────────────────────────────────────────╮
# │                   History Settings                       │
# ╰──────────────────────────────────────────────────────────╯

# History file locations
export LESSHISTFILE="$XDG_CACHE_HOME/less/history"
export MYSQL_HISTFILE="$XDG_DATA_HOME/mysql_history"
export PSQL_HISTORY="$XDG_DATA_HOME/psql_history"
export SQLITE_HISTORY="$XDG_DATA_HOME/sqlite_history"
export REDISCLI_HISTFILE="$XDG_DATA_HOME/redis_history"

# ╭──────────────────────────────────────────────────────────╮
# │                  Third-party Services                    │
# ╰──────────────────────────────────────────────────────────╯

# GitHub
export GITHUB_USER="${GITHUB_USER:-$(git config user.name)}"

# Vercel
export VERCEL_ORG_ID="${VERCEL_ORG_ID}"
export VERCEL_PROJECT_ID="${VERCEL_PROJECT_ID}"

# ╭──────────────────────────────────────────────────────────╮
# │              Machine-specific Overrides                  │
# ╰──────────────────────────────────────────────────────────╯

# Load local environment variables if they exist
[ -f "$HOME/.env.local" ] && source "$HOME/.env.local"

# Work-specific environment variables
[ -f "$HOME/.env.work" ] && source "$HOME/.env.work"
