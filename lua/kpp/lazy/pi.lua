return {
    "pablopunk/pi.nvim",
    config = function()
        require("pi").setup({
            provider = "gen-ai",
            model = "openai.eu.gpt-5.6-luna",
        })
    end,
}

