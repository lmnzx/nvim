vim.cmd("let g:netrw_listsyle = 3")
local opt = vim.opt

opt.relativenumber = true
opt.number = true

opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

opt.wrap = false

opt.ignorecase = true
opt.smartcase = true

opt.cursorline = true

opt.termguicolors = true
opt.conceallevel = 2
opt.scroll = 10
opt.scrolloff = 10

opt.signcolumn = "yes"

opt.backspace = "indent,eol,start"

opt.splitright = true
opt.splitbelow = true

opt.clipboard = "unnamedplus"

opt.cmdheight = 0
