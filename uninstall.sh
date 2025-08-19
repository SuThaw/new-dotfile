#!/bin/bash
# Complete Dotfiles Uninstallation Script
# Can remove everything or specific components

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[0;33m'
PURPLE='\033[0;35m'
NC='\033[0m' # No Color

# Variables
DOTFILES_DIR="$HOME/dotfiles"
BACKUP_DIR="$HOME/.dotfiles_backup"

# Component flags
REMOVE_ALL=false
REMOVE_SYMLINKS=false
REMOVE_ZSH=false
REMOVE_TMUX=false
REMOVE_NEOVIM=false
REMOVE_STARSHIP=false
REMOVE_GIT=false
REMOVE_TERMINALS=false
REMOVE_VSCODE=false
REMOVE_NVM=false
REMOVE_BUN=false
REMOVE_BREW=false
REMOVE_DOTFILES_DIR=false
FORCE_MODE=false

# Helper functions
print_step() {
  echo -e "\n${BLUE}==>${NC} $1"
}

print_success() {
  echo -e "${GREEN}  ✓${NC} $1"
}

print_error() {
  echo -e "${RED}  ✗${NC} $1"
}

print_warning() {
  echo -e "${YELLOW}  ⚠${NC} $1"
}

print_info() {
  echo -e "${PURPLE}  ℹ${NC} $1"
}

# Ask for confirmation
confirm() {
  if [ "$FORCE_MODE" = true ]; then
    return 0
  fi
  read -p "$(echo -e ${YELLOW}"$1 (y/n): "${NC})" -n 1 -r
  echo
  [[ $REPLY =~ ^[Yy]$ ]]
}

# Remove symlink if it exists
remove_symlink() {
  if [ -L "$1" ]; then
    rm -f "$1"
    print_success "Removed symlink: $(basename $1)"
  fi
}

# Restore from backup
restore_backup() {
  local file="$1"
  local most_recent=$(ls -td "$BACKUP_DIR"/*/ 2>/dev/null | head -n 1)
  
  if [ -n "$most_recent" ] && [ -e "$most_recent/$file" ]; then
    if confirm "Restore $(basename $file) from backup?"; then
      cp -R "$most_recent/$file" "$file"
      print_success "Restored $(basename $file) from backup"
    fi
  fi
}

# Show help
show_help() {
  echo "Dotfiles Uninstallation Script"
  echo ""
  echo "Usage: $0 [OPTIONS]"
  echo ""
  echo "Options:"
  echo "  --all              Remove everything (dotfiles, tools, configurations)"
  echo "  --symlinks         Remove all symlinks only"
  echo "  --zsh              Remove Zsh configuration and plugins"
  echo "  --tmux             Remove tmux configuration and plugins"
  echo "  --neovim           Remove Neovim configuration"
  echo "  --starship         Remove Starship configuration"
  echo "  --git              Remove Git configuration"
  echo "  --terminals        Remove terminal emulator configurations"
  echo "  --vscode           Remove VS Code configuration"
  echo "  --nvm              Remove NVM and Node.js"
  echo "  --bun              Remove Bun"
  echo "  --brew             Remove Homebrew (WARNING: removes ALL brew packages)"
  echo "  --dotfiles-dir     Remove the dotfiles directory"
  echo "  --force            Skip all confirmations"
  echo "  --help             Show this help message"
  echo ""
  echo "Examples:"
  echo "  $0 --all           # Remove everything"
  echo "  $0 --symlinks      # Remove only symlinks"
  echo "  $0 --zsh --tmux    # Remove only Zsh and tmux configs"
  echo "  $0 --all --force   # Remove everything without confirmation"
  exit 0
}

# Parse command line arguments
parse_args() {
  if [ $# -eq 0 ]; then
    show_help
  fi
  
  while [[ $# -gt 0 ]]; do
    case $1 in
      --all)
        REMOVE_ALL=true
        shift
        ;;
      --symlinks)
        REMOVE_SYMLINKS=true
        shift
        ;;
      --zsh)
        REMOVE_ZSH=true
        shift
        ;;
      --tmux)
        REMOVE_TMUX=true
        shift
        ;;
      --neovim|--nvim)
        REMOVE_NEOVIM=true
        shift
        ;;
      --starship)
        REMOVE_STARSHIP=true
        shift
        ;;
      --git)
        REMOVE_GIT=true
        shift
        ;;
      --terminals)
        REMOVE_TERMINALS=true
        shift
        ;;
      --vscode)
        REMOVE_VSCODE=true
        shift
        ;;
      --nvm)
        REMOVE_NVM=true
        shift
        ;;
      --bun)
        REMOVE_BUN=true
        shift
        ;;
      --brew|--homebrew)
        REMOVE_BREW=true
        shift
        ;;
      --dotfiles-dir)
        REMOVE_DOTFILES_DIR=true
        shift
        ;;
      --force)
        FORCE_MODE=true
        shift
        ;;
      --help|-h)
        show_help
        ;;
      *)
        print_error "Unknown option: $1"
        show_help
        ;;
    esac
  done
}

# Remove Zsh configuration
remove_zsh() {
  print_step "Removing Zsh configuration..."
  
  # Remove symlinks
  remove_symlink "$HOME/.zshrc"
  
  # Remove zsh component files
  if [ -d "$HOME/.zsh" ]; then
    for file in "$HOME/.zsh"/*.zsh; do
      if [ -L "$file" ]; then
        rm -f "$file"
      fi
    done
  fi
  
  # Remove zsh plugins
  if confirm "Remove Zsh plugins?"; then
    rm -rf "$HOME/.zsh/zsh-autosuggestions"
    rm -rf "$HOME/.zsh/zsh-syntax-highlighting"
    rm -rf "$HOME/.zsh/zsh-completions"
    rm -rf "$HOME/.zsh/zsh-history-substring-search"
    print_success "Zsh plugins removed"
  fi
  
  # Remove FZF
  if confirm "Remove FZF configuration?"; then
    rm -f "$HOME/.fzf.zsh"
    rm -f "$HOME/.fzf.bash"
    print_success "FZF configuration removed"
  fi
  
  # Restore backup if exists
  restore_backup "$HOME/.zshrc"
}

# Remove tmux configuration
remove_tmux() {
  print_step "Removing tmux configuration..."
  
  remove_symlink "$HOME/.config/tmux/tmux.conf"
  remove_symlink "$HOME/.config/tmux/tmux.reset.conf"
  
  if confirm "Remove tmux plugins (TPM)?"; then
    rm -rf "$HOME/.tmux"
    print_success "tmux plugins removed"
  fi
  
  restore_backup "$HOME/.config/tmux/tmux.conf"
}

# Remove Neovim configuration
remove_neovim() {
  print_step "Removing Neovim configuration..."
  
  if confirm "Remove entire Neovim configuration?"; then
    rm -rf "$HOME/.config/nvim"
    print_success "Neovim configuration removed"
    
    # Also remove Neovim cache and data
    if confirm "Also remove Neovim cache and data?"; then
      rm -rf "$HOME/.local/share/nvim"
      rm -rf "$HOME/.local/state/nvim"
      rm -rf "$HOME/.cache/nvim"
      print_success "Neovim cache and data removed"
    fi
  else
    # Just remove symlinks
    remove_symlink "$HOME/.config/nvim/init.lua"
    remove_symlink "$HOME/.config/nvim/lua/config/options.lua"
    remove_symlink "$HOME/.config/nvim/lua/config/keymaps.lua"
    remove_symlink "$HOME/.config/nvim/lua/plugins/user.lua"
  fi
}

# Remove Starship configuration
remove_starship() {
  print_step "Removing Starship configuration..."
  
  remove_symlink "$HOME/.config/starship.toml"
  restore_backup "$HOME/.config/starship.toml"
  
  if confirm "Uninstall Starship completely?"; then
    if command -v starship &>/dev/null; then
      sh -c 'rm "$(command -v starship)"'
      print_success "Starship uninstalled"
    fi
  fi
}

# Remove Git configuration
remove_git() {
  print_step "Removing Git configuration..."
  
  remove_symlink "$HOME/.gitconfig"
  remove_symlink "$HOME/.gitignore_global"
  
  restore_backup "$HOME/.gitconfig"
  restore_backup "$HOME/.gitignore_global"
}

# Remove terminal configurations
remove_terminals() {
  print_step "Removing terminal emulator configurations..."
  
  remove_symlink "$HOME/.config/wezterm/wezterm.lua"
  remove_symlink "$HOME/.config/ghostty/config"
  
  restore_backup "$HOME/.config/wezterm/wezterm.lua"
  restore_backup "$HOME/.config/ghostty/config"
}

# Remove VS Code configuration
remove_vscode() {
  print_step "Removing VS Code configuration..."
  
  local vscode_dir=""
  
  if [[ "$(uname -s)" == "Darwin" ]]; then
    vscode_dir="$HOME/Library/Application Support/Code/User"
  else
    vscode_dir="$HOME/.config/Code/User"
  fi
  
  if [ -n "$vscode_dir" ]; then
    remove_symlink "$vscode_dir/settings.json"
    remove_symlink "$vscode_dir/keybindings.json"
    remove_symlink "$vscode_dir/snippets"
    
    restore_backup "$vscode_dir/settings.json"
  fi
}

# Remove NVM and Node.js
remove_nvm() {
  print_step "Removing NVM and Node.js..."
  
  if confirm "This will remove NVM and all installed Node.js versions. Continue?"; then
    # Remove NVM directory
    rm -rf "$HOME/.nvm"
    
    # Remove NVM lines from shell configs
    for file in "$HOME/.bashrc" "$HOME/.zshrc" "$HOME/.profile"; do
      if [ -f "$file" ]; then
        # Backup first
        cp "$file" "$file.backup"
        # Remove NVM related lines
        sed -i.bak '/NVM_DIR/d' "$file"
        sed -i.bak '/nvm.sh/d' "$file"
        sed -i.bak '/nvm bash_completion/d' "$file"
      fi
    done
    
    print_success "NVM and Node.js removed"
  fi
}

# Remove Bun
remove_bun() {
  print_step "Removing Bun..."
  
  if confirm "Remove Bun?"; then
    # Remove Bun installation
    rm -rf "$HOME/.bun"
    
    # Remove Bun from PATH in shell configs
    for file in "$HOME/.bashrc" "$HOME/.zshrc" "$HOME/.profile"; do
      if [ -f "$file" ]; then
        sed -i.bak '/BUN_INSTALL/d' "$file"
        sed -i.bak '/\.bun/d' "$file"
      fi
    done
    
    print_success "Bun removed"
  fi
}

# Remove Homebrew
remove_homebrew() {
  print_step "Removing Homebrew..."
  
  print_warning "This will remove Homebrew and ALL installed packages!"
  if confirm "Are you absolutely sure you want to uninstall Homebrew?"; then
    if confirm "This is irreversible. Type 'yes' to confirm"; then
      /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/uninstall.sh)"
      print_success "Homebrew removed"
    fi
  fi
}

# Remove all symlinks only
remove_all_symlinks() {
  print_step "Removing all dotfile symlinks..."
  
  local symlinks=(
    "$HOME/.zshrc"
    "$HOME/.gitconfig"
    "$HOME/.gitignore_global"
    "$HOME/.config/starship.toml"
    "$HOME/.config/tmux/tmux.conf"
    "$HOME/.config/tmux/tmux.reset.conf"
    "$HOME/.config/wezterm/wezterm.lua"
    "$HOME/.config/ghostty/config"
    "$HOME/.config/nvim/init.lua"
    "$HOME/.config/nvim/lua/config/options.lua"
    "$HOME/.config/nvim/lua/config/keymaps.lua"
    "$HOME/.config/nvim/lua/plugins/user.lua"
  )
  
  for link in "${symlinks[@]}"; do
    remove_symlink "$link"
  done
  
  # Remove zsh component symlinks
  if [ -d "$HOME/.zsh" ]; then
    for file in "$HOME/.zsh"/*.zsh; do
      if [ -L "$file" ]; then
        rm -f "$file"
      fi
    done
  fi
  
  print_success "All symlinks removed"
}

# Remove dotfiles directory
remove_dotfiles_directory() {
  print_step "Removing dotfiles directory..."
  
  if [ -d "$DOTFILES_DIR" ]; then
    if confirm "Remove $DOTFILES_DIR?"; then
      rm -rf "$DOTFILES_DIR"
      print_success "Dotfiles directory removed"
    fi
  fi
}

# Clean up backup directory
cleanup_backups() {
  if [ -d "$BACKUP_DIR" ]; then
    if confirm "Remove all backup files?"; then
      rm -rf "$BACKUP_DIR"
      print_success "Backup directory removed"
    else
      print_info "Backup files preserved at: $BACKUP_DIR"
    fi
  fi
}

# Main uninstall function
main() {
  parse_args "$@"
  
  echo -e "${RED}"
  echo "╔══════════════════════════════════════════════════════════╗"
  echo "║                                                          ║"
  echo "║           🗑️  DOTFILES UNINSTALLATION WIZARD 🗑️          ║"
  echo "║                                                          ║"
  echo "╚══════════════════════════════════════════════════════════╝"
  echo -e "${NC}"
  echo ""
  
  # If --all flag is set, enable all removal options
  if [ "$REMOVE_ALL" = true ]; then
    REMOVE_SYMLINKS=true
    REMOVE_ZSH=true
    REMOVE_TMUX=true
    REMOVE_NEOVIM=true
    REMOVE_STARSHIP=true
    REMOVE_GIT=true
    REMOVE_TERMINALS=true
    REMOVE_VSCODE=true
    REMOVE_NVM=true
    REMOVE_BUN=true
    REMOVE_DOTFILES_DIR=true
    # Note: REMOVE_BREW is not automatically set even with --all for safety
  fi
  
  # Confirm before proceeding
  if [ "$REMOVE_ALL" = true ]; then
    print_warning "This will remove all dotfiles configurations!"
    if ! confirm "Are you sure you want to continue?"; then
      print_info "Uninstallation cancelled"
      exit 0
    fi
  fi
  
  # Execute removal based on flags
  if [ "$REMOVE_SYMLINKS" = true ]; then
    remove_all_symlinks
  else
    # Remove individual components
    [ "$REMOVE_ZSH" = true ] && remove_zsh
    [ "$REMOVE_TMUX" = true ] && remove_tmux
    [ "$REMOVE_NEOVIM" = true ] && remove_neovim
    [ "$REMOVE_STARSHIP" = true ] && remove_starship
    [ "$REMOVE_GIT" = true ] && remove_git
    [ "$REMOVE_TERMINALS" = true ] && remove_terminals
    [ "$REMOVE_VSCODE" = true ] && remove_vscode
  fi
  
  # Remove tools
  [ "$REMOVE_NVM" = true ] && remove_nvm
  [ "$REMOVE_BUN" = true ] && remove_bun
  [ "$REMOVE_BREW" = true ] && remove_homebrew
  
  # Remove dotfiles directory
  [ "$REMOVE_DOTFILES_DIR" = true ] && remove_dotfiles_directory
  
  # Clean up backups
  cleanup_backups
  
  echo ""
  print_success "Uninstallation complete!"
  
  if [ "$REMOVE_ALL" = true ] || [ "$REMOVE_ZSH" = true ]; then
    echo ""
    print_warning "You may need to restart your terminal for all changes to take effect"
    print_warning "Your default shell may have been reset to bash"
  fi
  
  echo ""
  print_info "Thank you for using dotfiles!"
}

# Run main function
main "$@"
