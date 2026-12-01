require("nvim-autopairs").setup({
    check_ts = false,
    enable_check_bracket_line = true,
    map_cr = false,
})

-- Enter and Tab accept the completion you picked; Enter on an unpicked menu is a plain newline.
local autopairs = require("nvim-autopairs")
local picked = function() return vim.fn.complete_info({ "selected" }).selected ~= -1 end
vim.keymap.set("i", "<CR>", function()
    if vim.fn.pumvisible() == 0 then return autopairs.autopairs_cr() end
    if picked() then return autopairs.esc("<C-y>") end
    return autopairs.esc("<C-e>") .. autopairs.autopairs_cr()
end, { expr = true, replace_keycodes = false, desc = "Accept completion or insert newline" })
vim.keymap.set("i", "<Tab>", function()
    if vim.fn.pumvisible() == 0 then return "<Tab>" end
    return picked() and "<C-y>" or "<C-n><C-y>"
end, { expr = true, desc = "Accept completion or insert tab" })
