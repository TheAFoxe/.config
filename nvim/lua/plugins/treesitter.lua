require('nvim-treesitter.config').setup({
    ensure_installed = { "lua", "gdscript", "python", "bash" },
    sync_install = false,
    auto_install = true,
    highlight = {
        enable = true,
    },
    indent = {
        enable = true,
    },
})
