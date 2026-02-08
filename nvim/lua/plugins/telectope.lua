require('telescope').setup({
    defaults = {
        buffer_previewer_maker = require('telescope.previewers').buffer_previewer_maker,
    },
    pickers = {
        find_files = {
            previewer = false,
        },
    },
})
