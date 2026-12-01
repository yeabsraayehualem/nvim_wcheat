
vim.g.mapleader = " "

-- Paste over selection without losing yanked text
vim.keymap.set("x", "p", [["_dP]], {
    desc = "Paste over selection without losing yanked text",
})

-- Delete without yanking
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]], {
    desc = "Delete without yanking",
})

-- Exit insert mode with Ctrl+C
vim.keymap.set("i", "<C-c>", "<Esc>", {
    desc = "Exit insert mode",
})

-- Clear search highlights
vim.keymap.set("n", "<C-c>", "<cmd>nohlsearch<CR>", {
    desc = "Clear search highlights",
    silent = true,
})

-- Move selected lines down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", {
    desc = "Move selected lines down",
})
-- Move selected lines up
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", {
    desc = "Move selected lines up",
})



vim.keymap.set("v","<", "<gv", {desc="Unindent and keep selection"})

vim.keymap.set("v",">", ">gv", {desc="Unindent and keep selection"})

vim.keymap.set("n","J","mzJ`z", { desc="Joins lines without moving corsor" })


-- A count fixes the jump size; on its own, Ctrl-d resets to half the window whenever it resizes.
vim.keymap.set("n","<C-d>","10<C-d>zz" , {desc="Scroll down 10 lines, cursor centered" })

vim.keymap.set("n","<C-u>","10<C-u>zz" , {desc="Scroll up 10 lines, cursor centered" })

vim.keymap.set("n","n", "nzzzv", { desc="Next seach result cursor centered" })
vim.keymap.set("n","N", "Nzzzv", { desc="Prev seach result cursor centered" })


vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word cursor is on globally" })
vim.keymap.set("n", "<leader>X", "<cmd>!chmod +x %<CR>", { silent = true, desc = "makes file executable" })
vim.keymap.set("n", "<leader>re", "<cmd>restart<cr>", { desc = "Restart config :restart)" })
vim.keymap.set("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
vim.keymap.set("n", "<leader>q", "<cmd>confirm quit<CR>", { desc = "Quit window" })
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Close buffer" })
vim.keymap.set({ "n", "i", "x" }, "<C-s>", "<cmd>write<CR>", { desc = "Save file" })
vim.keymap.set("n", "<leader>?", function() vim.ui.open("http://localhost:2109") end, { desc = "Open cheat sheet in browser" })

-- Move between splits without reaching for Ctrl-W.
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Focus left split" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Focus lower split" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Focus upper split" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Focus right split" })
