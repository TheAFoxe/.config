vim.g.mapleader = " "
local keymap = vim.keymap

-- Telescope
keymap.set('n', '<leader>ff', '<cmd>Telescope find_files<cr>', { desc = 'Find files' })
keymap.set('n', '<leader>fg', '<cmd>Telescope live_grep<cr>', { desc = 'Live grep' })
keymap.set('n', '<leader>fb', '<cmd>Telescope buffers<cr>', { desc = 'Find buffers' })

-- Neo-tree
keymap.set('n', '<leader>e', ':Neotree toggle<CR>', { desc = 'Toggle file tree' })

keymap.set('n', '<Up>', '<Nop>')
keymap.set('n', '<Down>', '<Nop>')
keymap.set('n', '<Left>', '<Nop>')
keymap.set('n', '<Right>', '<Nop>')

keymap.set('n', '<C-y>', '"+y')
keymap.set('v', '<C-y>', '"+y')

keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
