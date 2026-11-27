vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

local conform = require("conform")

conform.setup({
  formatters_by_ft = {
    lua = { "stylua" },
    cpp = { "clang-format" },
    ocaml = { "ocamlformat" },
    rust = { "rustfmt" },
  },
  formatters = {
    ocamlformat = {
      prepend_args = {
        "--if-then-else",
        "vertical",
        "--break-cases",
        "fit-or-vertical",
        "--type-decl",
        "sparse",
      },
    },
  },
  format_on_save = {
    lsp_fallback = true,
    async = false,
    timeout_ms = 1000,
  },
})

vim.keymap.set({ "n", "v" }, "<leader>mp", function()
  conform.format({
    lsp_fallback = false,
    async = false,
    timeout_ms = 1000,
  })
end, { desc = "Format file" })
