vim.g.cc = 'zig cc'

--Window stuff
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 8
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.splitright = true
vim.opt.splitbelow = false
vim.opt.switchbuf = { 'useopen', 'vsplit' }

--terminal
vim.opt.shell = "powershell"

--diagnostics
vim.diagnostic.config({
    virtual_text = {
        severity = { min = vim.diagnostic.severity.WARN },
    },
    signs = {
        severity = { min = vim.diagnostic.severity.WARN },
    },
    underline = {
        severity = { min = vim.diagnostic.severity.WARN },
    },
    severity_sort = true,
    update_in_insert = false,
})

--Explorer
vim.g.netrw_liststyle = 3

