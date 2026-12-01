vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("neo-tree").setup({
    close_if_last_window = true,
    enable_diagnostics = true,
    enable_git_status = true,
    enable_modified_markers = true,
    enable_opened_markers = true,
    source_selector = {
        winbar = true,
        statusline = false,
        content_layout = "start",
        truncation_character = "…",
        tabs_layout = "equal",
        sources = {
            { source = "filesystem", display_name = " Files " },
            { source = "buffers", display_name = " Open " },
            { source = "git_status", display_name = " Git " },
        },
    },
    window = { position = "left", width = 32 },
    filesystem = {
        follow_current_file = { enabled = true, leave_dirs_open = true },
        filtered_items = {
            visible = true,
            hide_dotfiles = false,
            hide_gitignored = true,
            hide_by_name = { "node_modules", "__pycache__", ".git" },
        },
        use_libuv_file_watcher = true,
        -- Opening a folder belongs to the snacks explorer; Neo-tree only opens when asked.
        hijack_netrw_behavior = "disabled",
    },
    buffers = {
        follow_current_file = { enabled = true },
    },
})

-- The main file tree is the snacks explorer (lua/explorer.lua); Neo-tree keeps the Open and Git views.
vim.keymap.set("n", "<leader>ob", "<cmd>Neotree toggle source=buffers position=left<CR>", { desc = "Toggle open files" })
vim.keymap.set("n", "<leader>og", "<cmd>Neotree toggle source=git_status position=left<CR>", { desc = "Toggle Git changes" })

