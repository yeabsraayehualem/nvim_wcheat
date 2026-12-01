require("conform").setup({
    formatters_by_ft = {
        python = { "ruff_format" },
        go = { "goimports", "gofmt" },
        rust = { "rustfmt" },
        htmldjango = { "djlint" },
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
        jsonc = { "prettier" },
        markdown = { "prettier" },
        yaml = { "prettier" },
        html = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
        lua = { "stylua" },
    },
    format_on_save = nil,
})
vim.keymap.set("n", "<leader>fm", function()
    require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format current file" })
