require("mason").setup()
require("mason-lspconfig").setup({
    ensure_installed = {
        "basedpyright", "ruff", "gopls", "ts_ls", "eslint", "html", "cssls",
        "emmet_language_server", "lemminx", "lua_ls", "jsonls", "yamlls",
        "tailwindcss", "dockerls", "taplo",
    },
    -- Mason keeps these installed, but running them beside basedpyright duplicates every diagnostic.
    automatic_enable = { exclude = { "pyright", "pylsp" } },
})

-- Formatters and the Tree-sitter CLI are not language servers, so mason-lspconfig skips them.
local registry = require("mason-registry")
registry.refresh(function()
    for _, name in ipairs({ "prettier", "stylua", "goimports", "djlint", "tree-sitter-cli" }) do
        local pkg = registry.get_package(name)
        if not pkg:is_installed() then pkg:install() end
    end
end)

-- rust-analyzer comes from rustup, so it always matches the active toolchain.
vim.lsp.config("rust_analyzer", {
    settings = { ["rust-analyzer"] = { check = { command = "clippy" } } },
})
vim.lsp.enable("rust_analyzer")

-- Django templates still want HTML completion and Emmet.
vim.lsp.config("html", { filetypes = { "html", "htmldjango" } })
vim.lsp.config("emmet_language_server", {
    filetypes = { "html", "htmldjango", "css", "scss", "javascriptreact", "typescriptreact" },
})

-- Odoo uses dynamic model fields extensively, so keep Python analysis useful without
-- overwhelming the editor with false positives. Ruff handles linting/import fixes.
vim.lsp.config("basedpyright", {
    settings = { basedpyright = { analysis = {
        typeCheckingMode = "basic",
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "openFilesOnly",
    } } },
    before_init = function(_, config)
        local root = config.root_dir or vim.fn.getcwd()
        for _, venv in ipairs({ ".venv", "venv", "env" }) do
            local python = root .. "/" .. venv .. "/bin/python"
            if vim.fn.executable(python) == 1 then
                config.settings.python = { pythonPath = python }
                break
            end
        end
        -- Odoo addons often run in Docker, so `import odoo` can't resolve on the host.
        -- Set ODOO_SRC to a checkout to get navigation into core; otherwise stay quiet.
        if vim.fs.root(0, { "__manifest__.py", "odoo-bin" }) then
            local analysis = (config.settings --[[@as table]]).basedpyright.analysis
            analysis.extraPaths = { vim.fs.joinpath(root, "addons"), vim.env.ODOO_SRC }
            analysis.diagnosticSeverityOverrides = {
                reportAttributeAccessIssue = "none",
                reportMissingImports = "none",
                reportMissingModuleSource = "none",
                reportOptionalMemberAccess = "none",
                reportCallIssue = "none",
                reportArgumentType = "none",
            }
        end
    end,
})
vim.lsp.config("ruff", {
    init_options = { settings = { organizeImports = true } },
    on_attach = function(client) client.server_capabilities.hoverProvider = false end,
})
vim.lsp.config("lua_ls", { settings = { Lua = { diagnostics = { globals = { "vim" } } } } })

vim.diagnostic.config({
    severity_sort = true,
    virtual_text = { spacing = 2, prefix = "●" },
    float = { border = "rounded", source = "if_many" },
    underline = true,
    update_in_insert = false,
})

local group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true })
vim.api.nvim_create_autocmd("LspAttach", {
    group = group,
    callback = function(ev)
        local map = function(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
        end
        map("gd", vim.lsp.buf.definition, "LSP: definition")
        map("gD", vim.lsp.buf.declaration, "LSP: declaration")
        map("gi", vim.lsp.buf.implementation, "LSP: implementation")
        map("gr", vim.lsp.buf.references, "LSP: references")
        map("K", vim.lsp.buf.hover, "LSP: hover docs")
        map("<leader>rn", vim.lsp.buf.rename, "LSP: rename symbol")
        map("<leader>ca", vim.lsp.buf.code_action, "LSP: code action")
        map("<leader>ld", vim.diagnostic.open_float, "LSP: line diagnostic")
        map("[d", function() vim.diagnostic.jump({ count = -1 }) end, "Previous diagnostic")
        map("]d", function() vim.diagnostic.jump({ count = 1 }) end, "Next diagnostic")
        map("<leader>li", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }), { bufnr = ev.buf })
        end, "LSP: toggle inlay hints")
    end,
})

-- Treat Odoo XML/QWeb templates as XML for parsing and language-server support.
vim.filetype.add({
    extension = { qweb = "xml" },
    pattern = {
        [".*/views/.*%.xml"] = "xml",
        [".*/static/src/xml/.*%.xml"] = "xml",
    },
})
