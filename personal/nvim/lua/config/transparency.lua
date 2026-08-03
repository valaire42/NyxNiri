local groups = {
  "Normal",
  "NormalNC",
  "NormalFloat",
  "FloatBorder",
  "SignColumn",
  "EndOfBuffer",
  "FoldColumn",
  "LineNr",
  "NeoTreeNormal",
  "NeoTreeNormalNC",
  "TelescopeNormal",
  "TelescopeBorder",
  "WhichKeyNormal",
  "LazyNormal",
  "MasonNormal",
  "SnacksNormal",
  "SnacksNormalNC",
  "StatusLine",
  "StatusLineNC",
  "WinBar",
  "WinBarNC",
}

local function apply()
  for _, group in ipairs(groups) do
    vim.api.nvim_set_hl(0, group, { bg = "none" })
  end
end

local augroup = vim.api.nvim_create_augroup("lazyvim_transparent_background", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup,
  callback = apply,
})

-- Run before LazyVim starts so the first rendered frame is transparent.
apply()

return { apply = apply }
