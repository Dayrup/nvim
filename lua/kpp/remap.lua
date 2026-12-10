vim.g.mapleader = " "


-- hover is K
vim.keymap.set("n", "K", vim.lsp.buf.hover, {} )


----------------- Navigation

---------- Intra file navigation
-- Functions
vim.keymap.set("n", "gd", vim.lsp.buf.definition, {} ) -- Go Definition
vim.keymap.set("n", "gr", vim.lsp.buf.references, {}) -- Go References


--------- Extra file navigation
-- File explorere stuff
vim.keymap.set("n", "<leader>ge", vim.cmd.Ex ) -- Go Explorer
vim.keymap.set("n", "<leader>gp", vim.cmd.Re ) -- Go Previous
-- Buffer Controll
vim.keymap.set("n", "<leader>gb","<C-^>", { desc = "Go to previous buffer" }) -- Go Back
vim.keymap.set("n", "<leader>gf", "<cmd>bnext<CR>", { desc = "Go to next buffer" }) -- Go Forward
-- Jump Controll
vim.keymap.set("n", "<leader>b", "<C-o>", { desc = "Jump back" }) -- Back
vim.keymap.set("n", "<leader>f", "<C-i>", { desc = "Jump forward" }) -- Forward


-- Rename the selected variable
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, {} )


-- Toggle error handling
local inline_diagnostics_enabled = false

vim.diagnostic.config({
	virtual_text = false,
})

vim.keymap.set("n", "<leader>ti", function()
	inline_diagnostics_enabled = not inline_diagnostics_enabled

	vim.diagnostic.config({
		virtual_text = inline_diagnostics_enabled,
	})
end, { desc = "Toggle inline diagnostics" })

--------------- Terminal
-- Terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

