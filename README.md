# 🚀 Modern Development Dotfiles

A comprehensive, production-ready dotfiles setup for full-stack development with TypeScript, Go, and modern tooling.

![macOS](https://img.shields.io/badge/macOS-Sonoma%2B-black)
![Neovim](https://img.shields.io/badge/Neovim-0.9%2B-green)
![tmux](https://img.shields.io/badge/tmux-3.3%2B-blue)
![License](https://img.shields.io/badge/License-MIT-yellow)

## ✨ Features

### 🎯 Core Components
- **Shell**: Zsh with Starship prompt and powerful aliases
- **Editor**: Neovim with LazyVim, optimized for TypeScript/Go
- **Terminal Multiplexer**: tmux with vim navigation
- **Terminal Emulators**: WezTerm & Ghostty configurations
- **Version Control**: Enhanced Git with delta and 100+ aliases
- **Package Manager**: Homebrew with curated Brewfile

### 🛠️ Development Tools
- **Languages**: TypeScript, JavaScript, Go, Python, Rust
- **Node.js**: NVM for version management
- **Containers**: Docker & Kubernetes configurations
- **Databases**: PostgreSQL, MySQL, Redis, SQLite
- **Cloud**: AWS, GCP, Azure CLI tools

### 🎨 UI/UX
- **Theme**: Catppuccin Mocha everywhere
- **Font**: JetBrains Mono Nerd Font
- **Icons**: Nerd Font icons throughout
- **Transparency**: Subtle blur effects

## 📦 What's Included

```
dotfiles/
├── install.sh              # 🚀 Automated installation
├── uninstall.sh           # 🗑️  Clean uninstallation
├── Brewfile               # 📦 Homebrew packages
├── .zshrc                 # 🐚 Zsh configuration
├── .gitconfig             # 📝 Git configuration
├── .gitignore_global      # 🚫 Global gitignore
│
├── .config/
│   ├── nvim/             # ⚡ Neovim configuration
│   │   ├── init.lua
│   │   └── lua/
│   │       ├── config/
│   │       └── plugins/
│   ├── tmux/             # 🖼️  tmux configuration
│   ├── starship.toml     # 🚀 Starship prompt
│   ├── wezterm/          # 💻 WezTerm config
│   └── ghostty/          # 👻 Ghostty config
│
├── zsh/                  # 🐚 Zsh components
│   ├── aliases.zsh
│   ├── functions.zsh
│   ├── exports.zsh
│   └── completions.zsh
│
└── vscode/              # 📝 VS Code settings
    ├── settings.json
    └── extensions.txt
```

## 🚀 Quick Start

### Prerequisites

- macOS Sonoma or later (Intel or Apple Silicon)
- Git
- Terminal (Terminal.app, iTerm2, WezTerm, or Ghostty)

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/dotfiles.git ~/dotfiles
cd ~/dotfiles

# Run the installation script
./install.sh
```

The installation script will:
1. ✅ Install Homebrew (if not installed)
2. ✅ Install all packages from Brewfile
3. ✅ Setup Zsh with plugins and completions
4. ✅ Configure Starship prompt
5. ✅ Setup tmux with plugins
6. ✅ Install LazyVim for Neovim
7. ✅ Configure Git with delta
8. ✅ Setup terminal emulators
9. ✅ Configure VS Code
10. ✅ Install Node.js via NVM
11. ✅ Install Bun

### Post-Installation

1. **Restart your terminal** for all changes to take effect

2. **Install tmux plugins**: Start tmux and press `Ctrl+a` then `I` (capital i)

3. **Open Neovim** to auto-install plugins:
   ```bash
   nvim
   ```

## 🎮 Key Bindings

### tmux
- **Prefix**: `Ctrl+a` (changed from `Ctrl+b`)
- **Split vertical**: `Prefix + |`
- **Split horizontal**: `Prefix + -`
- **Navigate panes**: `Ctrl+h/j/k/l` (works with Neovim!)
- **Resize panes**: `Shift + Arrow keys`
- **New window**: `Prefix + c`
- **Switch windows**: `Alt+h/l` or `Alt+1-9`

### Neovim
- **Leader key**: `Space`
- **Find files**: `<leader>ff`
- **Live grep**: `<leader>fg`
- **File explorer**: `<leader>e`
- **LazyGit**: `<leader>gg`
- **Navigate splits**: `Ctrl+h/j/k/l` (seamless with tmux!)

### Git Aliases
```bash
git s          # status
git lg         # beautiful log
git wip        # save work in progress
git unwip      # undo WIP commit
git branches   # list branches by date
```

## 🔧 Customization

### Local Overrides

Create local configuration files that won't be tracked by git:

```bash
# Zsh local overrides
touch ~/.zshrc.local

# Git local config
touch ~/.gitconfig.local

# Work-specific environment variables
touch ~/.env.work
```

### Changing Themes

The setup uses Catppuccin Mocha theme. To change:

1. **Neovim**: Edit `~/.config/nvim/lua/plugins/user.lua`
2. **tmux**: Edit `~/.config/tmux/tmux.conf` 
3. **Starship**: Edit `~/.config/starship.toml`
4. **WezTerm**: Edit `~/.config/wezterm/wezterm.lua`

## 🗑️ Uninstallation

### Remove Everything
```bash
cd ~/dotfiles
./uninstall.sh --all
```

### Remove Specific Components
```bash
# Remove only Zsh configuration
./uninstall.sh --zsh

# Remove only Neovim configuration  
./uninstall.sh --neovim

# See all options
./uninstall.sh --help
```

## 📚 Documentation

### Directory Structure

- **`~/dev/projects`**: Personal projects
- **`~/dev/work`**: Work projects
- **`~/dev/learning`**: Learning materials
- **`~/dev/sandbox`**: Experimentation

### Useful Commands

```bash
# Dotfiles management
dots edit      # Edit dotfiles
dots reload    # Reload configuration
dots update    # Update from git

# Project navigation
proj           # Fuzzy find projects
tm             # tmux session manager

# Development
run            # Auto-detect and run project
create-ts-project  # Create TypeScript project
create-go-project  # Create Go project
```

## 🐛 Troubleshooting

### Neovim Issues
```bash
# Clear Neovim cache
rm -rf ~/.local/share/nvim
rm -rf ~/.local/state/nvim
rm -rf ~/.cache/nvim

# Reinstall plugins
nvim --headless "+Lazy! sync" +qa
```

### tmux Issues
```bash
# Reload tmux config
tmux source ~/.config/tmux/tmux.conf

# Reset tmux to defaults
tmux source ~/.config/tmux/tmux.reset.conf
```

### Zsh Issues
```bash
# Rebuild completion cache
rm -f ~/.zcompdump*
compinit
```

## 🤝 Contributing

Feel free to fork this repository and customize it for your needs! Pull requests for improvements are welcome.

## 📄 License

MIT License - See [LICENSE](LICENSE) file for details

## 🙏 Acknowledgments

- [LazyVim](https://github.com/LazyVim/LazyVim) - Neovim configuration framework
- [Catppuccin](https://github.com/catppuccin) - Beautiful pastel theme
- [Starship](https://starship.rs) - Cross-shell prompt
- [tmux](https://github.com/tmux/tmux) - Terminal multiplexer

## 📞 Support

If you encounter any issues or have questions:

1. Check the [Troubleshooting](#-troubleshooting) section
2. Search existing issues
3. Create a new issue with details about your problem

---

<div align="center">
  Made with ❤️ for developers who love beautiful, functional terminals
</div>
