vim.g.mapleader = " "
local keymap = vim.keymap

keymap.set("n", "-", "<cmd>Oil<CR>")
keymap.set("i", "jk", "<ESC>")
keymap.set("n", "<leader>sv", ":vnew<CR>", { desc = "Split window vertically" })
keymap.set("n", "<leader>sh", ":new<CR>", { desc = "Split window horizontally" })
keymap.set("n", "<leader>rn", vim.lsp.buf.rename)
keymap.set("n", "<leader>nh", ":nohl<CR>")
keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Actions" })
keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Code Rename" })
keymap.set("n", "<leader>k", vim.lsp.buf.hover, { desc = "Hover Documentation" })
keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover (alt)" })
keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Goto Definition" })
