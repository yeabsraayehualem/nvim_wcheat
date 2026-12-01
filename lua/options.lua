vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local opt = vim.o
opt.termguicolors = true
opt.number = true
opt.relativenumber = false
opt.signcolumn = "yes"
opt.cursorline = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.mousescroll = "ver:2,hor:4"
opt.wrap = false
opt.colorcolumn = "100"
opt.splitbelow = true
opt.splitright = true
opt.laststatus = 3
opt.showmode = false
opt.showcmd = true
opt.cmdheight = 0
opt.updatetime = 250
opt.timeoutlen = 400
vim.opt.completeopt = { "menu", "menuone", "noselect" }
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"
opt.expandtab = true
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.smartindent = true
opt.breakindent = true
opt.undofile = true
local undo_dir = vim.fn.stdpath("state") .. "/undo"
vim.fn.mkdir(undo_dir, "p")
opt.undodir = undo_dir
opt.swapfile = false
opt.backup = false
vim.opt.clipboard:append("unnamedplus")
vim.opt.isfname:append("@-@")
vim.opt.fillchars = { eob = " " }

vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Briefly highlight yanked text",
    callback = function() vim.hl.hl_op() end,
})

-- Python and Rust stay at four spaces; frontend and Go files use their ecosystem defaults.
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "javascript", "javascriptreact", "typescript", "typescriptreact", "json", "yaml", "html", "css", "scss", "xml", "lua", "jsonc", "htmldjango" },
    callback = function() vim.opt_local.shiftwidth = 2; vim.opt_local.tabstop = 2; vim.opt_local.softtabstop = 2 end,
})
vim.api.nvim_create_autocmd("FileType", {
    pattern = "go",
    callback = function() vim.opt_local.expandtab = false; vim.opt_local.shiftwidth = 4; vim.opt_local.tabstop = 4 end,
})
