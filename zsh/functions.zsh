#!/usr/bin/env zsh
# ═══════════════════════════════════════════════════════════════════════════
#  Additional Functions - FIXED VERSION (No Conflicts)
# ═══════════════════════════════════════════════════════════════════════════

# ╭──────────────────────────────────────────────────────────╮
# │                    Git Functions                         │
# ╰──────────────────────────────────────────────────────────╯

# Interactive git log browser
glog() {
  git log --graph --color=always --format="%C(auto)%h%d %s %C(black)%C(bold)%cr" "$@" |
  fzf --ansi --no-sort --reverse --tiebreak=index \
      --preview 'echo {} | grep -o "[a-f0-9]\{7\}" | head -1 | xargs git show --color=always' \
      --bind "enter:execute:echo {} | grep -o '[a-f0-9]\{7\}' | head -1 | xargs git show --color=always | less -R"
}

# Git commit browser with preview
gshow() {
  git log --graph --color=always \
      --format="%C(auto)%h%d %s %C(black)%C(bold)%cr" "$@" |
  fzf --ansi --no-sort --reverse --tiebreak=index \
      --bind=ctrl-s:toggle-sort \
      --preview 'grep -o "[a-f0-9]\{7,\}" <<< {} | xargs git show --color=always' \
      --bind "enter:execute:
                (grep -o '[a-f0-9]\{7,\}' | head -1 |
                xargs -I % sh -c 'git show --color=always % | less -R') <<< {}"
}

# Interactive git branch switcher
gbf() {
  local branches branch
  branches=$(git branch --all | grep -v HEAD) &&
  branch=$(echo "$branches" |
           fzf -d $(( 2 + $(wc -l <<< "$branches") )) +m \
               --preview 'git log --oneline --graph --date=short --color=always --pretty="format:%C(auto)%cd %h%d %s" $(echo {} | sed s/^..// | cut -d" " -f1)') &&
  git checkout $(echo "$branch" | sed "s/.* //" | sed "s#remotes/[^/]*/##")
}

# Git stash browser
gstashf() {
  local out k reflog
  out=($(git stash list --pretty='%C(yellow)%gd %C(green)%s' |
    fzf --ansi --no-sort --reverse --print-query --query="${1}" \
        --preview 'git stash show -p --color=always $(echo {} | cut -d" " -f1)' \
        --expect=ctrl-d,ctrl-p))
  k="${out[1]}"
  reflog="${out[-1]}"
  [ -n "$reflog" ] || return
  reflog=$(echo "$reflog" | cut -d' ' -f1)
  case "$k" in
    ctrl-d) git stash drop "$reflog" ;;
    ctrl-p) git stash pop "$reflog" ;;
    *) git stash apply "$reflog" ;;
  esac
}

# Create PR from command line (requires gh CLI) - RENAMED from pr()
create_pr() {
  if command -v gh &> /dev/null; then
    gh pr create --web
  else
    echo "GitHub CLI (gh) is not installed"
  fi
}

# Git branch cleanup - removes merged branches
gbclean() {
  git branch --merged | grep -v "\*\|main\|master\|develop" | xargs -n 1 git branch -d
}

# Git clean - interactive file cleaning
gclean() {
  echo "Select what to clean:"
  echo "1) Dry run - show what would be removed"
  echo "2) Clean files only"
  echo "3) Clean files and directories"
  echo "4) Cancel"
  read -r choice
  
  case $choice in
    1) git clean -fdn ;;
    2) git clean -f ;;
    3) git clean -fd ;;
    4) echo "Cancelled" ;;
    *) echo "Invalid choice" ;;
  esac
}

# ╭──────────────────────────────────────────────────────────╮
# │                   Docker Functions                       │
# ╰──────────────────────────────────────────────────────────╯

# Select and remove docker images
drmi() {
  docker images | tail -n +2 | fzf --multi --reverse | awk '{print $3}' | xargs -r docker rmi
}

# Select and stop docker containers - RENAMED from dstop()
docker_stop() {
  docker ps | tail -n +2 | fzf --multi --reverse | awk '{print $1}' | xargs -r docker stop
}

# Select and remove docker containers
drm() {
  docker ps -a | tail -n +2 | fzf --multi --reverse | awk '{print $1}' | xargs -r docker rm
}

# Docker logs with fzf
dlogs() {
  local container
  container=$(docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}" | tail -n +2 | fzf --reverse | awk '{print $1}')
  [ -n "$container" ] && docker logs -f "$container"
}

# Docker exec with fzf
dexec() {
  local container
  container=$(docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}" | tail -n +2 | fzf --reverse | awk '{print $1}')
  [ -n "$container" ] && docker exec -it "$container" "${1:-/bin/bash}"
}

# Clean docker system
dclean() {
  echo "Cleaning Docker system..."
  docker container prune -f
  docker image prune -f
  docker network prune -f
  docker volume prune -f
  echo "Docker system cleaned!"
}

# ╭──────────────────────────────────────────────────────────╮
# │                 Development Functions                    │
# ╰──────────────────────────────────────────────────────────╯

# Create a new TypeScript project
create-ts-project() {
  local project_name="${1:-my-ts-project}"
  mkdir "$project_name" && cd "$project_name"
  npm init -y
  npm i -D typescript @types/node ts-node nodemon prettier eslint @typescript-eslint/parser @typescript-eslint/eslint-plugin
  npx tsc --init
  echo "node_modules" > .gitignore
  echo "dist" >> .gitignore
  echo ".env" >> .gitignore
  mkdir src
  echo 'console.log("Hello TypeScript!");' > src/index.ts
  echo "TypeScript project '$project_name' created!"
}

# Create a new Go project
create-go-project() {
  local project_name="${1:-my-go-project}"
  mkdir "$project_name" && cd "$project_name"
  go mod init "github.com/$(git config user.name)/$project_name"
  mkdir -p cmd/$project_name pkg internal
  cat > cmd/$project_name/main.go << 'EOF'
package main

import "fmt"

func main() {
    fmt.Println("Hello, Go!")
}
EOF
  echo "Go project '$project_name' created!"
}

# Run any project based on available files
run() {
  if [ -f "package.json" ]; then
    if [ -f "bun.lockb" ]; then
      bun run dev || bun run start
    elif [ -f "yarn.lock" ]; then
      yarn dev || yarn start
    elif [ -f "pnpm-lock.yaml" ]; then
      pnpm dev || pnpm start
    else
      npm run dev || npm run start
    fi
  elif [ -f "go.mod" ]; then
    go run .
  elif [ -f "Cargo.toml" ]; then
    cargo run
  elif [ -f "requirements.txt" ]; then
    python main.py || python app.py
  else
    echo "No recognized project structure found"
  fi
}

# Open project in editor
code-project() {
  local dir
  dir=$(find ~/dev -mindepth 1 -maxdepth 3 -type d -name ".git" | sed 's/\/.git$//' | fzf --preview 'eza --tree --level=2 --color=always {} | head -200')
  [ -n "$dir" ] && code "$dir"
}

# ╭──────────────────────────────────────────────────────────╮
# │                   Database Functions                     │
# ╰──────────────────────────────────────────────────────────╯

# Quick database backup
db-backup() {
  local db_name="${1}"
  local backup_dir="${2:-$HOME/backups}"
  local timestamp=$(date +%Y%m%d_%H%M%S)
  
  if [ -z "$db_name" ]; then
    echo "Usage: db-backup <database_name> [backup_directory]"
    return 1
  fi
  
  mkdir -p "$backup_dir"
  
  # Try PostgreSQL first
  if command -v pg_dump &> /dev/null; then
    pg_dump "$db_name" > "$backup_dir/${db_name}_${timestamp}.sql"
    echo "PostgreSQL backup saved to: $backup_dir/${db_name}_${timestamp}.sql"
  # Try MySQL
  elif command -v mysqldump &> /dev/null; then
    mysqldump "$db_name" > "$backup_dir/${db_name}_${timestamp}.sql"
    echo "MySQL backup saved to: $backup_dir/${db_name}_${timestamp}.sql"
  else
    echo "No database dump utility found"
    return 1
  fi
}

# ╭──────────────────────────────────────────────────────────╮
# │                   Network Functions                      │
# ╰──────────────────────────────────────────────────────────╯

# Test API endpoint
api-test() {
  local method="${1:-GET}"
  local url="${2}"
  local data="${3}"
  
  if [ -z "$url" ]; then
    echo "Usage: api-test [METHOD] <URL> [DATA]"
    return 1
  fi
  
  if [ -n "$data" ]; then
    curl -X "$method" "$url" \
      -H "Content-Type: application/json" \
      -d "$data" | jq '.' 2>/dev/null || cat
  else
    curl -X "$method" "$url" | jq '.' 2>/dev/null || cat
  fi
}

# Port scanner
scan-ports() {
  local host="${1:-localhost}"
  local start_port="${2:-1}"
  local end_port="${3:-65535}"
  
  echo "Scanning $host from port $start_port to $end_port..."
  for port in $(seq $start_port $end_port); do
    timeout 1 bash -c "echo >/dev/tcp/$host/$port" 2>/dev/null && echo "Port $port is open"
  done
}

# Get public IP info
ipinfo() {
  curl -s "https://ipinfo.io/${1}" | jq '.'
}

# ╭──────────────────────────────────────────────────────────╮
# │                    File Functions                        │
# ╰──────────────────────────────────────────────────────────╯

# Create file with directory structure
mkfile() {
  mkdir -p "$(dirname "$1")" && touch "$1"
}

# Bulk rename files
bulk-rename() {
  local pattern="${1}"
  local replacement="${2}"
  
  if [ -z "$pattern" ] || [ -z "$replacement" ]; then
    echo "Usage: bulk-rename <pattern> <replacement>"
    return 1
  fi
  
  for file in *"$pattern"*; do
    [ -e "$file" ] || continue
    new_name="${file//$pattern/$replacement}"
    mv -i "$file" "$new_name"
    echo "Renamed: $file -> $new_name"
  done
}

# Find large files
find-large() {
  local size="${1:-100M}"
  find . -type f -size +$size -exec ls -lh {} \; | awk '{ print $NF ": " $5 }'
}

# Convert video to gif
video-to-gif() {
  local input="${1}"
  local output="${2:-output.gif}"
  
  if [ -z "$input" ]; then
    echo "Usage: video-to-gif <input_video> [output.gif]"
    return 1
  fi
  
  if command -v ffmpeg &> /dev/null; then
    ffmpeg -i "$input" -vf "fps=10,scale=320:-1:flags=lanczos" -c:v pam -f image2pipe - | convert -delay 10 - -loop 0 -layers optimize "$output"
    echo "GIF created: $output"
  else
    echo "ffmpeg is required but not installed"
  fi
}

# ╭──────────────────────────────────────────────────────────╮
# │                   System Functions                       │
# ╰──────────────────────────────────────────────────────────╯

# System information
sysinfo() {
  echo "System Information"
  echo "=================="
  echo "Hostname: $(hostname)"
  echo "OS: $(uname -s)"
  echo "Kernel: $(uname -r)"
  echo "Architecture: $(uname -m)"
  echo "CPU: $(sysctl -n machdep.cpu.brand_string 2>/dev/null || lscpu | grep 'Model name' | cut -d':' -f2 | xargs)"
  echo "Memory: $(free -h 2>/dev/null | awk '/^Mem:/ {print $2}' || sysctl -n hw.memsize | awk '{print $0/1024/1024/1024 " GB"}')"
  echo "Disk Usage:"
  df -h | grep -E '^/dev/'
}

# Clean system caches (macOS)
clean-cache() {
  if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "Cleaning system caches..."
    sudo purge
    sudo rm -rf ~/Library/Caches/*
    sudo rm -rf /Library/Caches/*
    sudo rm -rf /System/Library/Caches/*
    echo "Caches cleaned!"
  else
    echo "This function is for macOS only"
  fi
}

# ╭──────────────────────────────────────────────────────────╮
# │                    AWS Functions                         │
# ╰──────────────────────────────────────────────────────────╯

# Switch AWS profile
aws-profile() {
  local profile
  profile=$(aws configure list-profiles | fzf --height 40% --reverse)
  if [ -n "$profile" ]; then
    export AWS_PROFILE="$profile"
    echo "AWS Profile set to: $profile"
  fi
}

# List EC2 instances
ec2-list() {
  aws ec2 describe-instances \
    --query 'Reservations[*].Instances[*].[InstanceId,State.Name,InstanceType,PublicIpAddress,Tags[?Key==`Name`]|[0].Value]' \
    --output table
}

# ╭──────────────────────────────────────────────────────────╮
# │                   Helper Functions                       │
# ╰──────────────────────────────────────────────────────────╯

# Calculator with history - THIS IS THE FUNCTION VERSION
calc() {
  local result
  result=$(echo "$@" | bc -l 2>/dev/null)
  if [ $? -eq 0 ]; then
    echo "$@ = $result"
    echo "$@ = $result" >> ~/.calc_history
  else
    echo "Error in calculation"
  fi
}

# Show calculator history
calc-history() {
  if [ -f ~/.calc_history ]; then
    tail -n 20 ~/.calc_history
  else
    echo "No calculation history found"
  fi
}

# Generate QR code
qrcode() {
  local data="${1}"
  if [ -z "$data" ]; then
    echo "Usage: qrcode <data>"
    return 1
  fi
  
  if command -v qrencode &> /dev/null; then
    qrencode -t UTF8 "$data"
  else
    echo "qrencode is required but not installed"
  fi
}

# URL shortener
shorten() {
  local url="${1}"
  if [ -z "$url" ]; then
    echo "Usage: shorten <url>"
    return 1
  fi
  
  curl -s "https://is.gd/create.php?format=simple&url=$url"
}

# ╭──────────────────────────────────────────────────────────╮
# │                 Project Navigation                       │
# ╰──────────────────────────────────────────────────────────╯

# Project navigation function (not an alias!)
proj() {
  local dir
  dir=$(find ~/dev ~/projects ~/work -mindepth 1 -maxdepth 2 -type d 2>/dev/null | fzf --preview 'eza --tree --level=2 --color=always {} | head -200')
  [ -n "$dir" ] && cd "$dir"
}
