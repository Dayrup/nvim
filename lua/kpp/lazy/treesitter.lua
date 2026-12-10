return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter.install").prefer_git = true	

	    local configs = require("nvim-treesitter.config")

	    configs.setup({
	        ensure_installed = {
		    "lua", "python", "vim", "vimdoc", "javascript", "typescript", "html"
	        },
	        sync_install = false,
	        highlight = { enable = true },
	        indent = { enable = true },
            })
    end
}

