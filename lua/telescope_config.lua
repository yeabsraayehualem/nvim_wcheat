require("telescope").setup({
    defaults = {
        sorting_strategy = "ascending",
        layout_config = {
            horizontal = {
                prompt_position = "top",
                preview_width = 0.55,
            },
            width = 0.90,
            height = 0.85,
        },
    },
})

local builtin = require("telescope.builtin")

-- Browse folders like the explorer, with the same search bar on top.
require("telescope").setup({
    extensions = { file_browser = { hijack_netrw = false, grouped = true, hidden = { file_browser = true, folder_browser = true } } },
})
require("telescope").load_extension("file_browser")
local file_browser = require("telescope").extensions.file_browser.file_browser
vim.keymap.set("n", "<leader>fe", file_browser, { desc = "Browse files with search" })
vim.keymap.set("n", "<leader>fE", function()
    file_browser({ path = "%:p:h", select_buffer = true })
end, { desc = "Browse files from current file" })

vim.keymap.set("n", "<leader>ff", builtin.find_files, {
    desc = "Find files",
})

vim.keymap.set("n", "<C-p>", builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fo", builtin.oldfiles, { desc = "Recent files" })

vim.keymap.set("n", "<leader>fg", builtin.live_grep, {
    desc = "Search file contents",
})

vim.keymap.set("n", "<leader>fb", builtin.buffers, {
    desc = "Find open buffers",
})

-- Search file contents, limited to one language's files (ripgrep --glob).
local function grep_types(globs, label)
    return function()
        local args = {}
        for _, g in ipairs(globs) do
            table.insert(args, "--glob=" .. g)
        end
        builtin.live_grep({ additional_args = args, prompt_title = "Live Grep (" .. label .. ")" })
    end
end

vim.keymap.set("n", "<leader>fp", grep_types({ "*.py", "*.pyi" }, "Python"), { desc = "Search Python files" })
vim.keymap.set("n", "<leader>fj", grep_types({ "*.js", "*.jsx", "*.mjs", "*.cjs", "*.ts", "*.tsx" }, "JS/TS"),
    { desc = "Search JS/TS files" })
vim.keymap.set("n", "<leader>fx", grep_types({ "*.xml" }, "XML"), { desc = "Search XML files" })
vim.keymap.set("n", "<leader>fh", grep_types({ "*.html", "*.htm" }, "HTML"), { desc = "Search HTML files" })
vim.keymap.set("n", "<leader>fd", grep_types({ "*.dart" }, "Dart"), { desc = "Search Dart files" })

vim.keymap.set("n", "<leader>fH", builtin.help_tags, {
    desc = "Search Neovim help",
})

vim.keymap.set("n", "<leader>fa", function()
    builtin.find_files({
        hidden = true,
        no_ignore = false,
    })
end, {
    desc = "Find hidden files",
})

vim.keymap.set("n", "<leader>fr", builtin.lsp_references, { desc = "Search references" })
vim.keymap.set("n", "<leader>fs", builtin.lsp_document_symbols, { desc = "Search symbols in file" })
vim.keymap.set("n", "<leader>fS", builtin.lsp_workspace_symbols, { desc = "Search symbols in workspace" })
