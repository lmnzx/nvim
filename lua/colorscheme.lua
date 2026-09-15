vim.o.background = "dark"

vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "catppuccin",
  callback = function()
    local groups = {
      "Normal",
      "NormalNC",
      "NormalFloat",
      "FloatBorder",
      "FloatTitle",
      "SignColumn",
      "LineNr",
      "CursorLineNr",
      "FoldColumn",
      "StatusLine",
      "StatusLineNC",
      "TabLine",
      "TabLineFill",
      "WinSeparator",
      "Pmenu",
      "EndOfBuffer",
      "MsgArea",
    }
    for _, g in ipairs(groups) do
      local hl = vim.api.nvim_get_hl(0, { name = g, link = false })
      hl.bg = "#000000"
      vim.api.nvim_set_hl(0, g, hl)
    end
  end,
})

vim.cmd.colorscheme("catppuccin")
