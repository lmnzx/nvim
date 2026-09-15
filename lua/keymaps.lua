vim.g.mapleader = " "
local keymap = vim.keymap

keymap.set("n", "-", "<cmd>Oil<CR>")
keymap.set("i", "jk", "<ESC>")

keymap.set("n", "<leader>sv", ":vnew<CR>", { desc = "Split window vertically" })
keymap.set("n", "<leader>sh", ":new<CR>", { desc = "Split window horizontally" })

keymap.set("n", "<leader>rn", vim.lsp.buf.rename)

keymap.set("n", "<leader>nh", ":nohl<CR>")

keymap.set("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", { noremap = true, silent = true })
