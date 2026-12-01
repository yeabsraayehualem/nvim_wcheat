-- The sidebar file tree, with a search box always visible at the top.
require("snacks").setup({
    -- Opening a folder (`nvim .` or `:e src/`) shows the explorer.
    explorer = { replace_netrw = true },
    picker = {
        ui_select = false,
        sources = {
            explorer = {
                hidden = true,
                -- Start in the search box so typing filters straight away.
                focus = "input",
                actions = {
                    -- Enter on a search match opens the file at once; folders keep the reveal-in-tree behavior.
                    open_match = function(picker, item, action)
                        if item and not item.dir then
                            Snacks.picker.actions.jump(picker, item, action)
                        else
                            require("snacks.explorer.actions").actions.confirm(picker, item, action)
                        end
                    end,
                },
                win = {
                    -- Esc steps down into the list instead of closing the sidebar.
                    input = {
                        keys = {
                            ["<Esc>"] = { "focus_list", mode = { "i", "n" } },
                            ["<CR>"] = { "open_match", mode = { "i", "n" } },
                        },
                    },
                    -- Ctrl-n closes the sidebar from inside it too, matching the global toggle.
                    list = { keys = { ["<C-n>"] = "close" } },
                },
            },
        },
    },
})

-- The code-completion menu would cover the tree and catch Up/Down/Enter in the search box.
vim.api.nvim_create_autocmd("FileType", {
    pattern = "snacks_picker_input",
    callback = function() vim.b.minicompletion_disable = true end,
})

local function explorer() return Snacks.picker.get({ source = "explorer" })[1] end

vim.keymap.set("n", "<C-n>", function()
    local picker = explorer()
    if picker then picker:close() else Snacks.explorer() end
end, { desc = "Toggle file explorer" })
vim.keymap.set("n", "<leader>e", function()
    local picker = explorer()
    if picker then picker:focus("input") else Snacks.explorer() end
end, { desc = "Search in file explorer" })


-- `nvim some/dir` makes that folder the project root, so searches start there.
vim.api.nvim_create_autocmd("VimEnter", {
    once = true,
    callback = function()
        -- The explorer has already replaced the folder's buffer by now, so read it from the arguments.
        local dir = vim.fn.argc() == 1 and vim.fn.argv(0) or ""
        if dir ~= "" and vim.fn.isdirectory(dir) == 1 then vim.cmd.cd(dir) end
    end,
})
