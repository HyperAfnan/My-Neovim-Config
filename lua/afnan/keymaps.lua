function keymap(mode, lhs, rhs)
	vim.keymap.set(mode, lhs, rhs, { remap = true, silent = true })
end

keymap("n", "<A-q>", ":q<CR>")
keymap("n", "<A-w>", ":write<CR>")

keymap("n", "<space>", ":")

keymap("n", "<Tab>", ":bnext<CR>")
keymap("n", "<S-Tab>", ":bprev<CR>")

keymap("n", "sv", ":vsplit %<CR>")

keymap("n", "<S-q>", ":bd<CR>")

keymap("n", "<C-f>", function()
	Snacks.explorer()
end)

keymap("n", "<A-left>", "0")
keymap("n", "<A-right>", "$")
keymap("i", "<A-right>", "<ESC>$ i")
keymap("i", "<A-left>", "<ESC>0 i")

keymap("n", "<A-Up>", "<cmd>resize +2<cr>")
keymap("n", "<A-Down>", "<cmd>resize -2<cr>")
keymap("n", "<A-Left>", "<cmd>vertical resize +2<cr>")
keymap("n", "<A-Right>", "<cmd>vertical resize -2<cr>")

keymap("v", "<", "<gv")
keymap("v", ">", ">gv")
keymap("n", "<", "<<")
keymap("n", ">", ">>")

keymap("t", "<ESC>", "<C-\\><C-n>")

keymap("n", "<A-h>", "<C-w>h")
keymap("n", "<A-j>", "<C-w>j")
keymap("n", "<A-k>", "<C-w>k")
keymap("n", "<A-l>", "<C-w>l")

keymap("i", "<A-h>", "<esc><C-w>hi")
keymap("i", "<A-j>", "<esc><C-w>ji")
keymap("i", "<A-k>", "<esc><C-w>ki")
keymap("i", "<A-l>", "<esc><C-w>li")
keymap("i", "jk", "<ESC>")
keymap("i", "kj", "<ESC>")

keymap("n", "<C-n>", ":cnext<CR>")
keymap("n", "<C-p>", ":cprev<CR>")

-- incremental selection treesitter/lsp
keymap({ "n", "x", "o" }, "<A-o>", function()
	if vim.treesitter.get_parser(nil, nil, { error = false }) then
		require("vim.treesitter._select").select_parent(vim.v.count1)
	else
		vim.lsp.buf.selection_range(vim.v.count1)
	end
end)

keymap({ "n", "x", "o" }, "<A-i>", function()
	if vim.treesitter.get_parser(nil, nil, { error = false }) then
		require("vim.treesitter._select").select_child(vim.v.count1)
	else
		vim.lsp.buf.selection_range(-vim.v.count1)
	end
end)

keymap("n", ",tf", function()
	Snacks.picker.files()
end)

keymap("v", "K", ":m '>+1<CR>gv=gv")
keymap("v", "J", ":m '<-2<CR>gv=gv")
