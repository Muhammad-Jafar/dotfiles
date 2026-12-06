require("config.remote_clipboard").setup()
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.foldenable = true
vim.opt.foldmethod = "expr" -- "indent" for python, yaml
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99

vim.opt.scrolloff = 11

vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.colorcolumn = "100"
