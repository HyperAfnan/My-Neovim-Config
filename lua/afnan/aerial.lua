local gh = require("afnan.pack").gh
vim.pack.add({
	{ src = gh("stevearc/aerial.nvim") },
})

vim.cmd.packadd("aerial.nvim")
require("aerial").setup()
