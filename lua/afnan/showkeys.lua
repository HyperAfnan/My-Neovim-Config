local gh = require("afnan.pack").gh

vim.pack.add({
	{
		src = gh("nvzone/showkeys"),
	},
})
require("showkeys").setup({ enabled = true })

vim.keymap.set("n", "<cr>", ":ShowkeysToggle<cr>", { noremap = true, silent = true })
