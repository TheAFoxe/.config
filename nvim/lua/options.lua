local opt = vim.opt

vim.api.nvim_set_hl(0, '@type.builtin.gdscript', { link = type 'Type' })
vim.api.nvim_set_hl(0, '@lsp.type.class.gdscript', { link = type 'Type' })

opt.clipboard = "unnamedplus"

opt.number = true
opt.relativenumber = true

opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true

opt.ignorecase = true
opt.smartcase = true

opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true

opt.backup = false
opt.swapfile = false

opt.signcolumn = 'yes'

opt.splitright = true
opt.splitbelow = true

opt.list = true
opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

opt.scrolloff = 10

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank() end,
})

vim.api.nvim_create_autocmd('FileType', {
    pattern = 'gdscript',
    callback = function()
        vim.opt_local.autoindent = true
        vim.opt_local.smartindent = false
        vim.opt_local.expandtab = false
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 4
    end,
})

vim.g.have_nerd_font = true

