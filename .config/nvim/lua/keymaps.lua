-- ═══════════════════════════════════════════════════════════════════════════
--  Custom Keymaps Configuration
--  Description: Additional keymaps to enhance LazyVim defaults
-- ═══════════════════════════════════════════════════════════════════════════

-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- ╭──────────────────────────────────────────────────────────╮
-- │                   Better Defaults                        │
-- ╰──────────────────────────────────────────────────────────╯

-- Better up/down movement (respects word wrap)
keymap({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
keymap({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
keymap({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
keymap({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Move to window using the <ctrl> hjkl keys (works with tmux-navigator)
keymap("n", "<C-h>", "<C-w>h", { desc = "Go to left window", remap = true })
keymap("n", "<C-j>", "<C-w>j", { desc = "Go to lower window", remap = true })
keymap("n", "<C-k>", "<C-w>k", { desc = "Go to upper window", remap = true })
keymap("n", "<C-l>", "<C-w>l", { desc = "Go to right window", remap = true })

-- Resize window using <ctrl> arrow keys
keymap("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
keymap("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })
keymap("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease window width" })
keymap("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase window width" })

-- Move Lines
keymap("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Move down" })
keymap("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Move up" })
keymap("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move down" })
keymap("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move up" })
keymap("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move down" })
keymap("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move up" })

-- Better indenting
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Clear search with <esc>
keymap({ "i", "n" }, "<esc>", "<cmd>noh<cr><esc>", { desc = "Escape and clear hlsearch" })

-- Clear search, diff update and redraw
keymap(
  "n",
  "<leader>ur",
  "<Cmd>nohlsearch<Bar>diffupdate<Bar>normal! <C-L><CR>",
  { desc = "Redraw / clear hlsearch / diff update" }
)

-- Save file
keymap({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save file" })

-- New file
keymap("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })

-- Better paste
keymap("x", "<leader>p", [["_dP]], { desc = "Paste without yank" })

-- Delete without yank
keymap({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete without yank" })

-- Select all
keymap("n", "<C-a>", "ggVG", { desc = "Select all" })

-- ╭──────────────────────────────────────────────────────────╮
-- │                    Buffer Management                     │
-- ╰──────────────────────────────────────────────────────────╯

keymap("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
keymap("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
keymap("n", "[b", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
keymap("n", "]b", "<cmd>bnext<cr>", { desc = "Next Buffer" })
keymap("n", "<leader>bb", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })
keymap("n", "<leader>`", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })
keymap("n", "<leader>bd", LazyVim.ui.bufremove, { desc = "Delete Buffer" })
keymap("n", "<leader>bD", "<cmd>:bd<cr>", { desc = "Delete Buffer and Window" })

-- ╭──────────────────────────────────────────────────────────╮
-- │                      Tab Management                      │
-- ╰──────────────────────────────────────────────────────────╯

keymap("n", "<leader><tab>l", "<cmd>tablast<cr>", { desc = "Last Tab" })
keymap("n", "<leader><tab>o", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })
keymap("n", "<leader><tab>f", "<cmd>tabfirst<cr>", { desc = "First Tab" })
keymap("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
keymap("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
keymap("n", "<leader><tab>d", "<cmd>tabclose<cr>", { desc = "Close Tab" })
keymap("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })

-- ╭──────────────────────────────────────────────────────────╮
-- │                    Window Management                     │
-- ╰──────────────────────────────────────────────────────────╯

keymap("n", "<leader>ww", "<C-W>p", { desc = "Other Window", remap = true })
keymap("n", "<leader>wd", "<C-W>c", { desc = "Delete Window", remap = true })
keymap("n", "<leader>w-", "<C-W>s", { desc = "Split Window Below", remap = true })
keymap("n", "<leader>w|", "<C-W>v", { desc = "Split Window Right", remap = true })
keymap("n", "<leader>-", "<C-W>s", { desc = "Split Window Below", remap = true })
keymap("n", "<leader>|", "<C-W>v", { desc = "Split Window Right", remap = true })
keymap("n", "<leader>wm", function() LazyVim.toggle.maximize() end, { desc = "Maximize Toggle" })

-- ╭──────────────────────────────────────────────────────────╮
-- │                     Text Operations                      │
-- ╰──────────────────────────────────────────────────────────╯

-- Duplicate lines
keymap("n", "<leader>dd", "yyp", { desc = "Duplicate line down" })
keymap("n", "<leader>dD", "yyP", { desc = "Duplicate line up" })
keymap("v", "<leader>d", "y'>p", { desc = "Duplicate selection" })

-- Join lines without moving cursor
keymap("n", "J", "mzJ`z", opts)

-- Keep cursor centered when scrolling
keymap("n", "<C-d>", "<C-d>zz", opts)
keymap("n", "<C-u>", "<C-u>zz", opts)
keymap("n", "n", "nzzzv", opts)
keymap("n", "N", "Nzzzv", opts)

-- ╭──────────────────────────────────────────────────────────╮
-- │                    Search & Replace                      │
-- ╰──────────────────────────────────────────────────────────╯

-- Search word under cursor
keymap("n", "<leader>sw", [[/\<<C-r><C-w>\><CR>]], { desc = "Search word under cursor" })

-- Replace word under cursor
keymap("n", "<leader>rw", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })

-- Visual mode search
keymap("v", "//", [[y/\V<C-R>=escape(@",'/\')<CR><CR>]], { desc = "Search selection" })

-- ╭──────────────────────────────────────────────────────────╮
-- │                      Toggle Options                      │
-- ╰──────────────────────────────────────────────────────────╯

keymap("n", "<leader>uf", function() LazyVim.format.toggle() end, { desc = "Toggle Auto Format (Global)" })
keymap("n", "<leader>uF", function() LazyVim.format.toggle(true) end, { desc = "Toggle Auto Format (Buffer)" })
keymap("n", "<leader>us", function() LazyVim.toggle("spell") end, { desc = "Toggle Spelling" })
keymap("n", "<leader>uw", function() LazyVim.toggle("wrap") end, { desc = "Toggle Word Wrap" })
keymap("n", "<leader>uL", function() LazyVim.toggle("relativenumber") end, { desc = "Toggle Relative Line Numbers" })
keymap("n", "<leader>ul", function() LazyVim.toggle.number() end, { desc = "Toggle Line Numbers" })
keymap("n", "<leader>ud", function() LazyVim.toggle.diagnostics() end, { desc = "Toggle Diagnostics" })
keymap("n", "<leader>uc", function() LazyVim.toggle("conceallevel", false, { 0, 2 }) end, { desc = "Toggle Conceal" })
keymap("n", "<leader>uT", function() if vim.b.ts_highlight then vim.treesitter.stop() else vim.treesitter.start() end end, { desc = "Toggle Treesitter Highlight" })
keymap("n", "<leader>ub", function() LazyVim.toggle("background", false, { "light", "dark" }) end, { desc = "Toggle Background" })

-- ╭──────────────────────────────────────────────────────────╮
-- │                    Terminal Mappings                     │
-- ╰──────────────────────────────────────────────────────────╯

-- Terminal Navigation
keymap("t", "<esc><esc>", "<c-\\><c-n>", { desc = "Enter Normal Mode" })
keymap("t", "<C-h>", "<cmd>wincmd h<cr>", { desc = "Go to Left Window" })
keymap("t", "<C-j>", "<cmd>wincmd j<cr>", { desc = "Go to Lower Window" })
keymap("t", "<C-k>", "<cmd>wincmd k<cr>", { desc = "Go to Upper Window" })
keymap("t", "<C-l>", "<cmd>wincmd l<cr>", { desc = "Go to Right Window" })
keymap("t", "<C-/>", "<cmd>close<cr>", { desc = "Hide Terminal" })
keymap("t", "<c-_>", "<cmd>close<cr>", { desc = "which_key_ignore" })

-- ╭──────────────────────────────────────────────────────────╮
-- │                     Git Integration                      │
-- ╰──────────────────────────────────────────────────────────╯

keymap("n", "<leader>gg", function() LazyVim.lazygit( { cwd = LazyVim.root.git() }) end, { desc = "Lazygit (Root Dir)" })
keymap("n", "<leader>gG", function() LazyVim.lazygit() end, { desc = "Lazygit (cwd)" })
keymap("n", "<leader>gb", LazyVim.lazygit.blame_line, { desc = "Git Blame Line" })
keymap("n", "<leader>gB", LazyVim.lazygit.browse, { desc = "Git Browse" })

keymap("n", "<leader>gf", function()
  local git_path = vim.api.nvim_buf_get_name(0)
  LazyVim.lazygit({args = { "-f", vim.trim(git_path) }})
end, { desc = "Lazygit Current File History" })

keymap("n", "<leader>gl", function()
  LazyVim.lazygit({ args = { "log" }, cwd = LazyVim.root.git() })
end, { desc = "Lazygit Log" })
keymap("n", "<leader>gL", function()
  LazyVim.lazygit({ args = { "log" } })
end, { desc = "Lazygit Log (cwd)" })

-- ╭──────────────────────────────────────────────────────────╮
-- │                  Quickfix and Location                   │
-- ╰──────────────────────────────────────────────────────────╯

keymap("n", "<leader>xl", "<cmd>lopen<cr>", { desc = "Location List" })
keymap("n", "<leader>xq", "<cmd>copen<cr>", { desc = "Quickfix List" })
keymap("n", "[q", vim.cmd.cprev, { desc = "Previous Quickfix" })
keymap("n", "]q", vim.cmd.cnext, { desc = "Next Quickfix" })

-- ╭──────────────────────────────────────────────────────────╮
-- │                     Diagnostic                           │
-- ╰──────────────────────────────────────────────────────────╯

local diagnostic_goto = function(next, severity)
  local go = next and vim.diagnostic.goto_next or vim.diagnostic.goto_prev
  severity = severity and vim.diagnostic.severity[severity] or nil
  return function()
    go({ severity = severity })
  end
end

keymap("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
keymap("n", "]d", diagnostic_goto(true), { desc = "Next Diagnostic" })
keymap("n", "[d", diagnostic_goto(false), { desc = "Prev Diagnostic" })
keymap("n", "]e", diagnostic_goto(true, "ERROR"), { desc = "Next Error" })
keymap("n", "[e", diagnostic_goto(false, "ERROR"), { desc = "Prev Error" })
keymap("n", "]w", diagnostic_goto(true, "WARN"), { desc = "Next Warning" })
keymap("n", "[w", diagnostic_goto(false, "WARN"), { desc = "Prev Warning" })

-- ╭──────────────────────────────────────────────────────────╮
-- │                  Neovide Specific (macOS)                │
-- ╰──────────────────────────────────────────────────────────╯

if vim.g.neovide then
  keymap({"n", "v"}, "<D-c>", '"+y', { desc = "Copy to clipboard" })
  keymap({"n", "v"}, "<D-v>", '"+p', { desc = "Paste from clipboard" })
  keymap({"n", "i", "v"}, "<D-s>", "<cmd>w<cr>", { desc = "Save file" })
  keymap("n", "<D-a>", "ggVG", { desc = "Select all" })
  keymap("n", "<D-f>", "/", { desc = "Search" })
  keymap("n", "<D-z>", "u", { desc = "Undo" })
  keymap("n", "<D-Z>", "<C-r>", { desc = "Redo" })
end
