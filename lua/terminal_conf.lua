vim.pack.add({
    "https://github.com/akinsho/toggleterm.nvim",
})

require("toggleterm").setup({
    size = function(term)
        if term.direction == "horizontal" then
            return 15
        elseif term.direction == "vertical" then
            return math.floor(vim.o.columns * 0.4)
        end
    end,
    open_mapping = [[<C-\>]],   -- toggle from normal AND terminal mode
    direction = "horizontal",   -- bottom panel, like VS Code
    start_in_insert = true,
    insert_mappings = false,
    persist_size = true,
    close_on_exit = true,
    shade_terminals = false,
})

-- Terminal-mode keymaps
function _G.set_terminal_keymaps()
    local opts = { buffer = 0 }
    vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], opts)  -- back to normal mode
    vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)
    vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)
    vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)
    vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)
end

vim.api.nvim_create_autocmd("TermOpen", {
    pattern = "term://*toggleterm#*",
    callback = function()
        set_terminal_keymaps()
        vim.wo.number = false
        vim.wo.relativenumber = false
    end,
})

-- Extra terminals
vim.keymap.set("n", "<leader>tf", "<Cmd>ToggleTerm direction=float<CR>", { desc = "Floating terminal" })
vim.keymap.set("n", "<leader>tv", "<Cmd>ToggleTerm direction=vertical<CR>", { desc = "Vertical terminal" })

-- Multiple terminals. Each one has a number. A new bottom terminal opens to the
-- right of the ones already open, so the panel splits like VS Code.
-- `2<C-\>` toggles terminal 2, `3<C-\>` terminal 3, and so on.
local function new_terminal()
    local max = 0
    for _, t in ipairs(require("toggleterm.terminal").get_all(true)) do
        if t.id > max then max = t.id end
    end
    vim.cmd((max + 1) .. "ToggleTerm direction=horizontal")
end
vim.keymap.set({ "n", "t" }, "<A-\\>", new_terminal, { desc = "New terminal (split)" })
vim.keymap.set("n", "<leader>tn", new_terminal, { desc = "New terminal (split)" })
vim.keymap.set("n", "<leader>ts", "<Cmd>TermSelect<CR>", { desc = "Pick a terminal" })
vim.keymap.set("n", "<leader>ta", "<Cmd>ToggleTermToggleAll<CR>", { desc = "Show/hide all terminals" })
vim.keymap.set("n", "<leader>tr", function()
    vim.ui.input({ prompt = "Terminal name: " }, function(name)
        if name and name ~= "" then vim.cmd("ToggleTermSetName " .. name) end
    end)
end, { desc = "Rename terminal" })
