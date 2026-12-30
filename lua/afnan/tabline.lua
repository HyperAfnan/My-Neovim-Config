local gh = require("afnan.pack").gh
vim.pack.add({
	{ src = gh("akinsho/bufferline.nvim") },
})

vim.cmd.packadd("bufferline.nvim")
vim.opt.termguicolors = true
require("bufferline").setup({})
