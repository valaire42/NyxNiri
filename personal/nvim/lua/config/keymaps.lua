-- Keymaps are loaded on the VeryLazy event, after LazyVim's defaults.
local map = vim.keymap.set

-- Save without leaving the current mode.
map({ "n", "i", "v" }, "<C-s>", "<cmd>silent update<cr>", { desc = "Save file" })

-- Keep the cursor centered while jumping through search results.
map("n", "n", "nzzzv", { desc = "Next search result" })
map("n", "N", "Nzzzv", { desc = "Previous search result" })

-- Move selected lines and keep the selection active.
map("v", "J", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })

-- Easier window resizing.
map("n", "<A-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
map("n", "<A-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })
map("n", "<A-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease window width" })
map("n", "<A-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase window width" })

-- Leave terminal mode with the same gesture used elsewhere in LazyVim.
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Enter normal mode" })

-- Open the terminal in the directory of the file being edited. When the
-- terminal is already focused, use the alternate (previous) file buffer so
-- the same shortcut can toggle that terminal closed again.
local function current_file_dir()
  local buffer = vim.api.nvim_get_current_buf()
  if vim.bo[buffer].buftype ~= "" then
    local alternate = vim.fn.bufnr("#")
    if alternate >= 0 and vim.api.nvim_buf_is_valid(alternate) then
      buffer = alternate
    end
  end

  local name = vim.api.nvim_buf_get_name(buffer)
  if vim.bo[buffer].buftype == "" and name ~= "" then
    return vim.fs.dirname(name)
  end
  return (vim.uv or vim.loop).cwd()
end

local function toggle_file_terminal()
  Snacks.terminal.focus(nil, { cwd = current_file_dir() })
end

map({ "n", "t" }, "<C-/>", toggle_file_terminal, { desc = "Terminal (File Dir)" })
-- Some terminals encode Ctrl-/ as Ctrl-_ instead.
map({ "n", "t" }, "<C-_>", toggle_file_terminal, { desc = "Terminal (File Dir)" })
