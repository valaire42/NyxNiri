-- These options are loaded before lazy.nvim starts.
vim.g.lazyvim_python_lsp = "basedpyright"
vim.g.lazyvim_python_ruff = "ruff"

-- Go is installed under ~/.local/go on this machine. Make it visible to
-- gopls, formatters and Mason even when Neovim is launched outside a login shell.
local go_bin = vim.fn.expand("~/.local/go/bin")
if vim.fn.isdirectory(go_bin) == 1 and not vim.env.PATH:find(go_bin, 1, true) then
  vim.env.PATH = go_bin .. ":" .. vim.env.PATH
end

local opt = vim.opt

-- Editing
opt.clipboard = "unnamedplus"
opt.confirm = true
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true
opt.wrap = false

-- Navigation and display
opt.cursorline = true
opt.number = true
opt.relativenumber = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.signcolumn = "yes"
opt.splitbelow = true
opt.splitright = true
opt.termguicolors = true
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Search and responsiveness
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"
opt.timeoutlen = 300
opt.updatetime = 200

-- Keep undo history between sessions. LazyVim creates the directory for us.
opt.undofile = true
