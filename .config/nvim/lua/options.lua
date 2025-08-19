-- ═══════════════════════════════════════════════════════════════════════════
--  Neovim Options Configuration
--  Description: Custom options that extend LazyVim defaults
-- ═══════════════════════════════════════════════════════════════════════════

-- Options are automatically loaded before lazy.nvim startup
-- Default options: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

local opt = vim.opt
local g = vim.g

-- ╭──────────────────────────────────────────────────────────╮
-- │                    General Settings                      │
-- ╰──────────────────────────────────────────────────────────╯

opt.autowrite = true -- Enable auto write
opt.clipboard = vim.env.SSH_TTY and "" or "unnamedplus" -- Sync with system clipboard
opt.completeopt = "menu,menuone,noselect"
opt.conceallevel = 2 -- Hide * markup for bold and italic, but not markers with substitutions
opt.confirm = true -- Confirm to save changes before exiting modified buffer
opt.cursorline = true -- Enable highlighting of the current line
opt.expandtab = true -- Use spaces instead of tabs
opt.formatoptions = "jcroqlnt" -- tcqj
opt.grepformat = "%f:%l:%c:%m"
opt.grepprg = "rg --vimgrep"
opt.ignorecase = true -- Ignore case
opt.inccommand = "nosplit" -- preview incremental substitute
opt.laststatus = 3 -- global statusline
opt.mouse = "a" -- Enable mouse mode
opt.number = true -- Print line number
opt.pumblend = 10 -- Popup blend
opt.pumheight = 10 -- Maximum number of entries in a popup
opt.relativenumber = true -- Relative line numbers
opt.scrolloff = 8 -- Lines of context
opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" }
opt.shiftround = true -- Round indent
opt.shiftwidth = 2 -- Size of an indent
opt.shortmess:append({ W = true, I = true, c = true, C = true })
opt.showmode = false -- Dont show mode since we have a statusline
opt.sidescrolloff = 8 -- Columns of context
opt.signcolumn = "yes" -- Always show the signcolumn, otherwise it would shift the text each time
opt.smartcase = true -- Don't ignore case with capitals
opt.smartindent = true -- Insert indents automatically
opt.spelllang = { "en" }
opt.splitbelow = true -- Put new windows below current
opt.splitkeep = "screen"
opt.splitright = true -- Put new windows right of current
opt.tabstop = 2 -- Number of spaces tabs count for
opt.termguicolors = true -- True color support
opt.timeoutlen = 300
opt.undofile = true
opt.undolevels = 10000
opt.updatetime = 200 -- Save swap file and trigger CursorHold
opt.virtualedit = "block" -- Allow cursor to move where there is no text in visual block mode
opt.wildmode = "longest:full,full" -- Command-line completion mode
opt.winminwidth = 5 -- Minimum window width
opt.wrap = false -- Disable line wrap

-- ╭──────────────────────────────────────────────────────────╮
-- │                   Visual Improvements                    │
-- ╰──────────────────────────────────────────────────────────╯

opt.list = true -- Show invisible characters
opt.listchars = {
  tab = "→ ",
  trail = "·",
  nbsp = "␣",
  extends = "❯",
  precedes = "❮",
  -- eol = "↵",
}

opt.fillchars = {
  foldopen = "",
  foldclose = "",
  fold = " ",
  foldsep = " ",
  diff = "╱",
  eob = " ",
}

opt.colorcolumn = "120" -- Show column marker at 120 characters
opt.linebreak = true -- Wrap lines at convenient points

-- ╭──────────────────────────────────────────────────────────╮
-- │                       Searching                          │
-- ╰──────────────────────────────────────────────────────────╯

opt.hlsearch = true -- Highlight search results
opt.incsearch = true -- Show search results as you type
opt.ignorecase = true -- Ignore case when searching
opt.smartcase = true -- Don't ignore case with capitals

-- ╭──────────────────────────────────────────────────────────╮
-- │                      Performance                         │
-- ╰──────────────────────────────────────────────────────────╯

opt.lazyredraw = false -- Don't redraw while executing macros
opt.synmaxcol = 240 -- Maximum column for syntax highlight
opt.updatetime = 200 -- Faster completion

-- ╭──────────────────────────────────────────────────────────╮
-- │                        Folding                           │
-- ╰──────────────────────────────────────────────────────────╯

opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true
opt.foldcolumn = "1"

-- Use treesitter for folding if available
if vim.fn.has("nvim-0.10") == 1 then
  opt.foldmethod = "expr"
  opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
  opt.foldtext = ""
else
  opt.foldmethod = "indent"
end

-- ╭──────────────────────────────────────────────────────────╮
-- │                     Backup & Swap                        │
-- ╰──────────────────────────────────────────────────────────╯

opt.backup = false -- Don't create backup files
opt.writebackup = false -- Don't backup before overwriting
opt.swapfile = false -- Don't create swap files

-- ╭──────────────────────────────────────────────────────────╮
-- │                  Global Variables                        │
-- ╰──────────────────────────────────────────────────────────╯

-- Fix markdown indentation settings
g.markdown_recommended_style = 0

-- Disable some providers for better performance
g.loaded_perl_provider = 0
g.loaded_ruby_provider = 0
g.loaded_node_provider = 0
g.loaded_python3_provider = 0

-- Set python3 host prog
if vim.fn.executable("python3") == 1 then
  g.python3_host_prog = vim.fn.exepath("python3")
end

-- LazyVim related
g.lazyvim_picker = "telescope"
g.lazyvim_python_lsp = "pyright"
g.lazyvim_python_ruff = "ruff_lsp"

-- Root detection
g.root_spec = { "lsp", { ".git", "lua" }, "cwd" }

-- ╭──────────────────────────────────────────────────────────╮
-- │                 File Type Specific                       │
-- ╰──────────────────────────────────────────────────────────╯

-- Go specific settings
vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  callback = function()
    vim.opt_local.expandtab = false
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
  end,
})

-- Python specific settings
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.expandtab = true
  end,
})

-- Markdown specific settings
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "md" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
    vim.opt_local.conceallevel = 0
  end,
})

-- JSON specific settings
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "json", "jsonc" },
  callback = function()
    vim.opt_local.conceallevel = 0
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
  end,
})

-- YAML specific settings
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "yaml", "yml" },
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.expandtab = true
  end,
})

-- ╭──────────────────────────────────────────────────────────╮
-- │                  Platform Specific                       │
-- ╰──────────────────────────────────────────────────────────╯

-- Set shell to zsh if available
if vim.fn.executable("zsh") == 1 then
  opt.shell = "zsh"
end

-- macOS specific
if vim.fn.has("macunix") == 1 then
  g.clipboard = {
    name = "macOS-clipboard",
    copy = {
      ["+"] = "pbcopy",
      ["*"] = "pbcopy",
    },
    paste = {
      ["+"] = "pbpaste",
      ["*"] = "pbpaste",
    },
    cache_enabled = 0,
  }
end

-- ╭──────────────────────────────────────────────────────────╮
-- │                   Neovim 0.10+ Features                  │
-- ╰──────────────────────────────────────────────────────────╯

if vim.fn.has("nvim-0.10") == 1 then
  opt.smoothscroll = true
  opt.foldexpr = "v:lua.require'lazyvim.util'.ui.foldexpr()"
  opt.foldmethod = "expr"
  opt.foldtext = ""
else
  opt.foldmethod = "indent"
  opt.foldtext = "v:lua.require'lazyvim.util'.ui.foldtext()"
end
