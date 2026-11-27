vim.lsp.enable({
  -- "clangd",
  "clice",
  "lua_ls",
  "ocaml_lsp",
  "rust_analyzer"
})

vim.diagnostic.config({
  virtual_text = true,
  virtual_lines = false,
  underline = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "E ",
      [vim.diagnostic.severity.WARN] = "W ",
      [vim.diagnostic.severity.INFO] = "I ",
      [vim.diagnostic.severity.HINT] = "H ",
    },
  },
  update_in_insert = false,
  severity_sort = true,
})
