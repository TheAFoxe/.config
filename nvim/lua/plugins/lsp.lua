local cmp_nvim_lsp = require('cmp_nvim_lsp')

local capabilities = cmp_nvim_lsp.default_capabilities()

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client.server_capabilities.semanticTokensProvider then
            vim.lsp.semanti_tokens.start(args.buf, client.id)
        end

        local opts = { buffer = bufnr, noremap = true, silent = true }

        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
        vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
        vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
        vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
    end,
})

-- GDScript LSP setup
vim.lsp.config('gdscript', {
    cmd = vim.lsp.rpc.connect('127.0.0.1', 6005),
    filetypes = { 'gdscript' },
    rootmarkers = { 'project.godot', '.git' },
    capabilities = require('cmp_nvim_lsp').default_capabilities(),
})

-- Enable GDScript LSP
vim.lsp.enable('gdscript')
