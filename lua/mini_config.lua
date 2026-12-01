require("mini.files").setup({
    mappings = { go_in = "<CR>", go_in_plus = "L", go_out = "_", go_out_plus = "H" },
    options = { use_as_default_explorer = false },
    windows = { preview = false },
})
vim.keymap.set("n", "-", function() require("mini.files").open() end, { desc = "File browser at current directory" })
vim.keymap.set("n", "<leader>-", function()
    require("mini.files").open(vim.api.nvim_buf_get_name(0), false)
    require("mini.files").reveal_cwd()
end, { desc = "File browser at current file" })

-- Keep real notifications, but drop the LSP progress popup that flickers while typing.
require("mini.notify").setup({ lsp_progress = { enable = false } })
vim.notify = require("mini.notify").make_notify()
require("mini.cmdline").setup()
require("mini.surround").setup()
require("mini.completion").setup({ lsp_completion = { auto_setup = true } })
vim.keymap.set("i", "<Down>", function()
    if vim.fn.pumvisible() == 1 then return "<C-n>" end
    return "<Down>"
end, { expr = true, replace_keycodes = true, desc = "Next completion item" })
vim.keymap.set("i", "<Up>", function()
    if vim.fn.pumvisible() == 1 then return "<C-p>" end
    return "<Up>"
end, { expr = true, replace_keycodes = true, desc = "Previous completion item" })
require("mini.snippets").setup({ snippets = { require("mini.snippets").gen_loader.from_lang() } })
MiniSnippets.start_lsp_server()
require("mini.tabline").setup()

local statusline = require("mini.statusline")
statusline.setup({
    content = {
        active = function()
            local mode, mode_hl = statusline.section_mode({})
            local recording = vim.fn.reg_recording()
            local head = vim.b.gitsigns_head
            return statusline.combine_groups({
                { hl = mode_hl, strings = { mode } },
                { hl = "MiniStatuslineDevinfo", strings = {
                    head and (" " .. head .. " " .. (vim.b.gitsigns_status or "")) or "",
                    statusline.section_diagnostics({}),
                } },
                "%<",
                { hl = "MiniStatuslineFilename", strings = { statusline.section_filename({}) } },
                "%=",
                { hl = mode_hl, strings = { recording ~= "" and ("recording @" .. recording) or "" } },
                { hl = "MiniStatuslineFileinfo", strings = { statusline.section_fileinfo({}) } },
                { hl = mode_hl, strings = { statusline.section_location({}) } },
            })
        end,
    },
})

-- The current plugin branch needs the tree-sitter CLI to compile parsers.
-- Keep startup clean on machines where that external tool is not installed yet.
local ts_ok, ts = pcall(require, "nvim-treesitter")
if ts_ok then
    local parsers = {
        "bash", "css", "go", "gomod", "html", "javascript", "json", "lua",
        "markdown", "markdown_inline", "python", "query", "tsx", "typescript",
        "vim", "vimdoc", "xml", "yaml", "rust", "toml", "htmldjango", "dockerfile",
        "sql", "scss", "gitcommit", "diff", "git_rebase", "gitignore",
    }
    if vim.fn.executable("tree-sitter") == 1 then
        ts.install(parsers)
    end
    vim.treesitter.language.register("tsx", "typescriptreact")
    vim.api.nvim_create_autocmd("FileType", {
        callback = function() pcall(vim.treesitter.start) end,
    })
    require("nvim-ts-autotag").setup()
end

local pick = require("mini.pick")
local extra = require("mini.extra")
pick.setup()
extra.setup()
vim.keymap.set("n", "<leader>pf", function() pick.builtin.files() end, { desc = "Find files" })
vim.keymap.set("n", "<leader>ps", function() pick.builtin.grep({ pattern = vim.fn.expand("<cword>") }) end, { desc = "Search word in project" })
vim.keymap.set("n", "<leader>vh", function() pick.builtin.help() end, { desc = "Search help" })
vim.keymap.set("n", "<leader>xx", function() extra.pickers.diagnostic() end, { desc = "Browse diagnostics" })
vim.keymap.set("n", "<leader>pk", function() extra.pickers.keymaps() end, { desc = "Search keymaps" })
