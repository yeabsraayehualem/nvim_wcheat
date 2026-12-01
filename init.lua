require("options")
require("keymaps")
require("pack")

require("mini_config")
require("lspconf")
require("telescope_config")
require("neo_tree")
require("explorer")
require("autopairs")
require("terminal_conf")
require("format")
require("commands")
require("git")
require("which-key").setup()

require("catppuccin").setup({
    flavour = "mocha",
    transparent_background = true,
    float = { transparent = true, solid = false },
})
vim.g.moonflyTransparent = true
vim.cmd.colorscheme("catppuccin")
