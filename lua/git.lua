local gitsigns = require("gitsigns")

gitsigns.setup({
    on_attach = function(buf)
        local map = function(lhs, rhs, desc, mode)
            vim.keymap.set(mode or "n", lhs, rhs, { buffer = buf, desc = desc })
        end
        local selected = function() return { vim.fn.line("."), vim.fn.line("v") } end
        map("]h", function() gitsigns.nav_hunk("next") end, "Next Git hunk")
        map("[h", function() gitsigns.nav_hunk("prev") end, "Previous Git hunk")
        map("<leader>hs", gitsigns.stage_hunk, "Stage or unstage hunk")
        map("<leader>hr", gitsigns.reset_hunk, "Reset hunk")
        map("<leader>hs", function() gitsigns.stage_hunk(selected()) end, "Stage selected lines", "v")
        map("<leader>hr", function() gitsigns.reset_hunk(selected()) end, "Reset selected lines", "v")
        map("<leader>hS", gitsigns.stage_buffer, "Stage file")
        map("<leader>hR", gitsigns.reset_buffer, "Reset file")
        map("<leader>hp", gitsigns.preview_hunk, "Preview hunk")
        map("<leader>gb", function() gitsigns.blame_line({ full = true }) end, "Blame this line")
        map("<leader>gt", gitsigns.toggle_current_line_blame, "Toggle inline blame")
        map("ih", gitsigns.select_hunk, "Inside hunk", { "o", "x" })
    end,
})

require("diffview").setup()

-- `<Esc>` must reach lazygit straight away, so drop the terminal's `<Esc><Esc>` mapping there.
local lazygit = require("toggleterm.terminal").Terminal:new({
    cmd = "lazygit",
    direction = "float",
    hidden = true,
    on_open = function(term) pcall(vim.keymap.del, "t", "<Esc><Esc>", { buffer = term.bufnr }) end,
})

local map = function(lhs, rhs, desc) vim.keymap.set("n", lhs, rhs, { desc = desc }) end
map("<leader>gs", "<cmd>DiffviewOpen<CR>", "Source control panel")
map("<leader>gq", "<cmd>DiffviewClose<CR>", "Close source control panel")
map("<leader>gh", "<cmd>DiffviewFileHistory %<CR>", "File history")
map("<leader>gH", "<cmd>DiffviewFileHistory<CR>", "Repository history")
map("<leader>gg", "<cmd>tab Git<CR>", "Git status (Fugitive)")
map("<leader>gd", "<cmd>Gvdiffsplit<CR>", "Git diff split")
map("<leader>gc", "<cmd>tab Git commit<CR>", "Commit staged changes")
map("<leader>gB", "<cmd>Git blame<CR>", "Blame whole file")
map("<leader>gp", "<cmd>Git push<CR>", "Push")
map("<leader>gP", "<cmd>Git pull<CR>", "Pull")
map("<leader>gl", function() lazygit:toggle() end, "Lazygit")
