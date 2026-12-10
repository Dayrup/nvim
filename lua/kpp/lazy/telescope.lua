return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        -- { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }, -- Remove for windows
    },
    config = function()
        require('telescope').setup({})
	local builtin = require('telescope.builtin')

	vim.keymap.set('n', '<leader>pf', builtin.find_files, { desc = "Telescope Find Files" })
    vim.keymap.set('n', '<C-p>', builtin.git_files, { desc = "Telescope Git Files" })
    vim.keymap.set('n', '<leader>conf', function() 
        builtin.find_files{ cwd=vim.fn.stdpath('config')}
    end, { desc = 'Open config' })
    vim.keymap.set('n', '<leader>ps', function()
        builtin.grep_string({ search = vim.fn.input("Grep > ") })
    end, { desc = "Telescope Grep Search" })
    end
}

