#!/bin/bash
# Complete Dotfiles Installation Script
# Handles everything from Homebrew to full environment setup

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[0;33m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Variables
DOTFILES_DIR="$HOME/dotfiles"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"
OS_TYPE="$(uname -s)"
ARCH_TYPE="$(uname -m)"

# ASCII Art Banner
print_banner() {
  echo -e "${CYAN}"
  echo "╔══════════════════════════════════════════════════════════╗"
  echo "║                                                          ║"
  echo "║           🚀 DOTFILES INSTALLATION WIZARD 🚀            ║"
  echo "║                                                          ║"
  echo "╚══════════════════════════════════════════════════════════╝"
  echo -e "${NC}"
  echo ""
  echo "OS: $OS_TYPE | Architecture: $ARCH_TYPE"
  echo "Dotfiles: $DOTFILES_DIR"
  echo ""
}

# Helper functions
print_step() {
  echo -e "\n${BLUE}==>${NC} $1"
}

print_success() {
  echo -e "${GREEN}  ✓${NC} $1"
}

print_error() {
  echo -e "${RED}  ✗${NC} $1"
  exit 1
}

print_warning() {
  echo -e "${YELLOW}  ⚠${NC} $1"
}

print_info() {
  echo -e "${PURPLE}  ℹ${NC} $1"
}

# Check if command exists
command_exists() {
  command -v "$1" &>/dev/null
}

# Ask for confirmation
confirm() {
  read -p "$(echo -e ${YELLOW}"$1 (y/n): "${NC})" -n 1 -r
  echo
  [[ $REPLY =~ ^[Yy]$ ]]
}

# Backup existing file
backup_file() {
  if [ -e "$1" ] && [ ! -L "$1" ]; then
    mkdir -p "$(dirname "$BACKUP_DIR/$1")"
    mv "$1" "$BACKUP_DIR/$1"
    print_warning "Backed up $(basename $1)"
  elif [ -L "$1" ]; then
    rm -f "$1"
  fi
}

# Create symlink
create_symlink() {
  local source="$1"
  local target="$2"
  
  mkdir -p "$(dirname "$target")"
  backup_file "$target"
  ln -sf "$source" "$target"
  print_success "Linked $(basename $target)"
}

# STEP 1: Install Homebrew
install_homebrew() {
  print_step "Installing Homebrew..."
  
  if command_exists brew; then
    print_success "Homebrew is already installed"
    print_info "Updating Homebrew..."
    brew update
  else
    print_info "Homebrew not found. Installing..."
    
    # Install Homebrew
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # Add Homebrew to PATH based on architecture
    if [[ "$ARCH_TYPE" == "arm64" ]]; then
      # Apple Silicon
      echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$HOME/.zprofile"
      eval "$(/opt/homebrew/bin/brew shellenv)"
      print_info "Configured Homebrew for Apple Silicon"
    else
      # Intel Mac
      echo 'eval "$(/usr/local/bin/brew shellenv)"' >> "$HOME/.zprofile"
      eval "$(/usr/local/bin/brew shellenv)"
      print_info "Configured Homebrew for Intel Mac"
    fi
    
    print_success "Homebrew installed successfully"
  fi
  
  # Verify installation
  if command_exists brew; then
    print_info "Homebrew version: $(brew --version | head -n1)"
  else
    print_error "Homebrew installation failed"
  fi
}

# STEP 2: Install packages from Brewfile
install_brew_packages() {
  print_step "Installing packages from Brewfile..."
  
  if [ ! -f "$DOTFILES_DIR/Brewfile" ]; then
    print_error "Brewfile not found at $DOTFILES_DIR/Brewfile"
  fi
  
  print_info "This will install all packages defined in Brewfile"
  print_info "This might take a while..."
  
  cd "$DOTFILES_DIR"
  brew bundle --file="$DOTFILES_DIR/Brewfile"
  
  print_success "All Brew packages installed"
}

# STEP 3: Install NVM (Node Version Manager)
install_nvm() {
  print_step "Installing NVM (Node Version Manager)..."
  
  if [ -d "$HOME/.nvm" ]; then
    print_success "NVM is already installed"
  else
    print_info "Installing NVM..."
    
    # Download and install NVM
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
    
    # Load NVM immediately for this session
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
    [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
    
    print_success "NVM installed successfully"
  fi
  
  # Install Node LTS
  if command_exists nvm; then
    print_info "Installing Node.js LTS..."
    nvm install --lts
    nvm use --lts
    nvm alias default node
    
    print_success "Node.js $(node --version) installed"
    
    # Install global npm packages
    print_info "Installing global npm packages..."
    npm install -g typescript ts-node nodemon yarn pnpm prettier eslint
    print_success "Global npm packages installed"
  else
    print_warning "NVM command not found. You may need to restart your shell"
  fi
}

# STEP 4: Install Bun
install_bun() {
  print_step "Installing Bun..."
  
  if command_exists bun; then
    print_success "Bun is already installed"
    print_info "Bun version: $(bun --version)"
  else
    print_info "Installing Bun..."
    curl -fsSL https://bun.sh/install | bash
    
    # Add Bun to PATH for current session
    export BUN_INSTALL="$HOME/.bun"
    export PATH="$BUN_INSTALL/bin:$PATH"
    
    print_success "Bun installed successfully"
  fi
}

# STEP 5: Setup Zsh configuration
setup_zsh() {
  print_step "Setting up Zsh configuration..."
  
  # Create necessary directories
  mkdir -p "$HOME/.zsh"
  mkdir -p "$HOME/.cache/zsh"
  mkdir -p "$HOME/.config"
  
  # Install Zsh plugins
  print_info "Installing Zsh plugins..."
  
  # Zsh Autosuggestions
  if [ ! -d "$HOME/.zsh/zsh-autosuggestions" ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions "$HOME/.zsh/zsh-autosuggestions"
    print_success "zsh-autosuggestions installed"
  else
    print_info "zsh-autosuggestions already installed"
  fi
  
  # Zsh Syntax Highlighting
  if [ ! -d "$HOME/.zsh/zsh-syntax-highlighting" ]; then
    git clone https://github.com/zsh-users/zsh-syntax-highlighting "$HOME/.zsh/zsh-syntax-highlighting"
    print_success "zsh-syntax-highlighting installed"
  else
    print_info "zsh-syntax-highlighting already installed"
  fi
  
  # Zsh Completions
  if [ ! -d "$HOME/.zsh/zsh-completions" ]; then
    git clone https://github.com/zsh-users/zsh-completions "$HOME/.zsh/zsh-completions"
    print_success "zsh-completions installed"
  else
    print_info "zsh-completions already installed"
  fi
  
  # Zsh History Substring Search
  if [ ! -d "$HOME/.zsh/zsh-history-substring-search" ]; then
    git clone https://github.com/zsh-users/zsh-history-substring-search "$HOME/.zsh/zsh-history-substring-search"
    print_success "zsh-history-substring-search installed"
  else
    print_info "zsh-history-substring-search already installed"
  fi
  
  # Setup FZF
  if command_exists fzf; then
    print_info "Configuring FZF..."
    $(brew --prefix)/opt/fzf/install --key-bindings --completion --no-update-rc --no-bash --no-fish
    print_success "FZF configured"
  fi
  
  # Link zshrc
  if [ -f "$DOTFILES_DIR/.zshrc" ]; then
    create_symlink "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
  fi
  
  # Link zsh component files
  if [ -d "$DOTFILES_DIR/zsh" ]; then
    for file in "$DOTFILES_DIR/zsh"/*.zsh; do
      if [ -f "$file" ]; then
        filename=$(basename "$file")
        create_symlink "$file" "$HOME/.zsh/$filename"
      fi
    done
  fi
  
  print_success "Zsh configuration complete"
}

# STEP 6: Install Starship prompt
install_starship() {
  print_step "Installing Starship prompt..."
  
  if command_exists starship; then
    print_success "Starship is already installed"
  else
    print_info "Installing Starship..."
    curl -sS https://starship.rs/install.sh | sh -s -- -y
    print_success "Starship installed"
  fi
  
  # Link Starship config
  if [ -f "$DOTFILES_DIR/.config/starship.toml" ]; then
    create_symlink "$DOTFILES_DIR/.config/starship.toml" "$HOME/.config/starship.toml"
  fi
}

# STEP 7: Setup tmux
setup_tmux() {
  print_step "Setting up tmux..."
  
  # Create tmux directories
  mkdir -p "$HOME/.config/tmux"
  mkdir -p "$HOME/.tmux/plugins"
  
  # Install TPM (Tmux Plugin Manager)
  if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
    print_info "Installing Tmux Plugin Manager..."
    git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
    print_success "TPM installed"
  else
    print_info "TPM already installed"
  fi
  
  # Link tmux config
  if [ -f "$DOTFILES_DIR/.config/tmux/tmux.conf" ]; then
    create_symlink "$DOTFILES_DIR/.config/tmux/tmux.conf" "$HOME/.config/tmux/tmux.conf"
  fi
  
  # Link tmux reset config
  if [ -f "$DOTFILES_DIR/.config/tmux/tmux.reset.conf" ]; then
    create_symlink "$DOTFILES_DIR/.config/tmux/tmux.reset.conf" "$HOME/.config/tmux/tmux.reset.conf"
  fi
  
  print_success "tmux configuration complete"
}

# STEP 8: Setup Neovim
setup_neovim() {
  print_step "Setting up Neovim with LazyVim..."
  
  # Backup existing config
  if [ -d "$HOME/.config/nvim" ] && [ ! -L "$HOME/.config/nvim" ]; then
    print_warning "Backing up existing Neovim configuration..."
    mv "$HOME/.config/nvim" "$BACKUP_DIR/nvim"
  fi
  
  # Install LazyVim
  if [ ! -d "$HOME/.config/nvim" ]; then
    print_info "Installing LazyVim..."
    git clone https://github.com/LazyVim/starter "$HOME/.config/nvim"
    rm -rf "$HOME/.config/nvim/.git"
    print_success "LazyVim installed"
  fi
  
  # Link custom configs
  mkdir -p "$HOME/.config/nvim/lua/config"
  mkdir -p "$HOME/.config/nvim/lua/plugins"
  
  if [ -f "$DOTFILES_DIR/.config/nvim/init.lua" ]; then
    create_symlink "$DOTFILES_DIR/.config/nvim/init.lua" "$HOME/.config/nvim/init.lua"
  fi
  
  if [ -f "$DOTFILES_DIR/.config/nvim/lua/config/options.lua" ]; then
    create_symlink "$DOTFILES_DIR/.config/nvim/lua/config/options.lua" "$HOME/.config/nvim/lua/config/options.lua"
  fi
  
  if [ -f "$DOTFILES_DIR/.config/nvim/lua/config/keymaps.lua" ]; then
    create_symlink "$DOTFILES_DIR/.config/nvim/lua/config/keymaps.lua" "$HOME/.config/nvim/lua/config/keymaps.lua"
  fi
  
  if [ -f "$DOTFILES_DIR/.config/nvim/lua/plugins/user.lua" ]; then
    create_symlink "$DOTFILES_DIR/.config/nvim/lua/plugins/user.lua" "$HOME/.config/nvim/lua/plugins/user.lua"
  fi
  
  print_success "Neovim configuration complete"
}

# STEP 9: Setup Git
setup_git() {
  print_step "Setting up Git configuration..."
  
  if [ -f "$DOTFILES_DIR/.gitconfig" ]; then
    create_symlink "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"
  fi
  
  if [ -f "$DOTFILES_DIR/.gitignore_global" ]; then
    create_symlink "$DOTFILES_DIR/.gitignore_global" "$HOME/.gitignore_global"
  fi
  
  print_success "Git configuration complete"
}

# STEP 10: Setup terminal emulators
setup_terminals() {
  print_step "Setting up terminal emulators..."
  
  # WezTerm
  if [ -f "$DOTFILES_DIR/.config/wezterm/wezterm.lua" ]; then
    create_symlink "$DOTFILES_DIR/.config/wezterm/wezterm.lua" "$HOME/.config/wezterm/wezterm.lua"
    print_success "WezTerm configured"
  fi
  
  # Ghostty
  if [ -f "$DOTFILES_DIR/.config/ghostty/config" ]; then
    create_symlink "$DOTFILES_DIR/.config/ghostty/config" "$HOME/.config/ghostty/config"
    print_success "Ghostty configured"
  fi
}

# STEP 11: Setup VS Code
setup_vscode() {
  print_step "Setting up VS Code..."
  
  local vscode_dir=""
  
  if [[ "$OS_TYPE" == "Darwin" ]]; then
    vscode_dir="$HOME/Library/Application Support/Code/User"
  elif [[ "$OS_TYPE" == "Linux" ]]; then
    vscode_dir="$HOME/.config/Code/User"
  fi
  
  if [ -n "$vscode_dir" ] && [ -d "$vscode_dir" ]; then
    if [ -f "$DOTFILES_DIR/vscode/settings.json" ]; then
      create_symlink "$DOTFILES_DIR/vscode/settings.json" "$vscode_dir/settings.json"
    fi
    
    # Install extensions
    if command_exists code && [ -f "$DOTFILES_DIR/vscode/extensions.txt" ]; then
      print_info "Installing VS Code extensions..."
      while IFS= read -r extension; do
        [ -n "$extension" ] && code --install-extension "$extension" --force 2>/dev/null
      done < "$DOTFILES_DIR/vscode/extensions.txt"
      print_success "VS Code extensions installed"
    fi
  fi
}

# STEP 12: Create project directories
create_project_structure() {
  print_step "Creating project directory structure..."
  
  local dirs=(
    "$HOME/dev/projects"
    "$HOME/dev/work"
    "$HOME/dev/personal"
    "$HOME/dev/learning"
    "$HOME/dev/sandbox"
    "$HOME/.local/bin"
  )
  
  for dir in "${dirs[@]}"; do
    mkdir -p "$dir"
  done
  
  print_success "Project directories created"
}

# STEP 13: Set Zsh as default shell
set_default_shell() {
  print_step "Setting Zsh as default shell..."
  
  if [[ "$SHELL" != *"zsh"* ]]; then
    if command_exists zsh; then
      if confirm "Set Zsh as your default shell?"; then
        chsh -s "$(which zsh)"
        print_success "Default shell changed to Zsh"
      fi
    fi
  else
    print_success "Zsh is already the default shell"
  fi
}

# Main installation flow
main() {
  clear
  print_banner
  
  # Create backup directory
  mkdir -p "$BACKUP_DIR"
  print_info "Backup directory: $BACKUP_DIR"
  
  # Confirm installation
  if ! confirm "This will install and configure your development environment. Continue?"; then
    print_warning "Installation cancelled"
    exit 0
  fi
  
  # Run installation steps
  install_homebrew
  install_brew_packages
  install_nvm
  install_bun
  setup_zsh
  install_starship
  setup_tmux
  setup_neovim
  setup_git
  setup_terminals
  setup_vscode
  create_project_structure
  set_default_shell
  
  # Success message
  echo ""
  print_success "🎉 Installation complete!"
  echo ""
  echo -e "${GREEN}Next steps:${NC}"
  echo "  1. Restart your terminal or run: source ~/.zshrc"
  echo "  2. In tmux, press Prefix + I to install plugins"
  echo "  3. In Neovim, plugins will auto-install on first launch"
  echo ""
  echo -e "${YELLOW}Quick commands:${NC}"
  echo "  tmux          - Start tmux session"
  echo "  nvim          - Open Neovim"
  echo "  lazygit       - Git UI"
  echo "  lazydocker    - Docker UI"
  echo ""
  print_info "Dotfiles location: $DOTFILES_DIR"
  print_info "Backup location: $BACKUP_DIR"
}

# Run main function
main "$@"
