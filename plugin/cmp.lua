vim.pack.add({
  "https://github.com/rafamadriz/friendly-snippets",
  "https://github.com/onsails/lspkind.nvim",
  { src = "https://github.com/Saghen/blink.cmp", version = vim.version.range("1.*") },
})

local lspkind = require("lspkind")
lspkind.init({ preset = "default" })

local function link_kind_highlights()
  local links = {
    Function = "@function",
    Method = "@function",
    Constructor = "@constructor",
    Variable = "@variable",
    Field = "@property",
    Property = "@property",
    Class = "@type",
    Struct = "@type",
    Interface = "@type",
    Enum = "@type",
    TypeParameter = "@type",
    Constant = "@constant",
    EnumMember = "@constant",
    Value = "@number",
    Unit = "@number",
    Keyword = "@keyword",
    Operator = "@operator",
    Text = "@string",
    Snippet = "Special",
    Module = "@module",
    File = "Directory",
    Folder = "Directory",
    Reference = "Directory",
    Color = "Special",
    Event = "Special",
  }
  for kind, group in pairs(links) do
    vim.api.nvim_set_hl(0, "BlinkCmpKind" .. kind, { link = group })
  end
  vim.api.nvim_set_hl(0, "BlinkCmpLabelDescription", { link = "Comment" })
end
link_kind_highlights()
vim.api.nvim_create_autocmd("ColorScheme", { callback = link_kind_highlights })

require("blink.cmp").setup({
  keymap = { preset = "super-tab" },

  appearance = {
    use_nvim_cmp_as_default = false,
    nerd_font_variant = "mono",
  },

  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },

  completion = {
    menu = {
      border = "none",
      scrollbar = false,
      draw = {
        padding = 1,
        gap = 1,
        treesitter = { "lsp" },
        columns = {
          { "kind_icon" },
          { "label",            gap = 1 },
          { "label_description" },
        },
        components = {
          kind_icon = {
            text = function(ctx)
              return (lspkind.symbol_map[ctx.kind] or ctx.kind_icon) .. ctx.icon_gap
            end,
          },
          label = { width = { fill = true, max = 50 } },
        },
      },
    },
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 200,
      window = { border = "none" },
    },
  },

  signature = { enabled = true, window = { border = "none" } },
})
