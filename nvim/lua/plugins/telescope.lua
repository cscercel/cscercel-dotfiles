return {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
    },
    config = function()
        require('telescope').setup {
            pickers = {
                find_files = {
                    theme = "ivy",
                    prompt_title = "",
                    results_title = "",
                    preview_title = "",
                },
                live_grep = {
                    theme = "ivy",
                    prompt_title = "",
                    results_title = "",
                    preview_title = "",
                },
                buffers = {
                    theme = "ivy",
                    prompt_title = "",
                    results_title = "",
                    preview_title = "",
                },
                diagnostics = {
                    theme = "ivy",
                    prompt_title = "",
                    results_title = "",
                    preview_title = "",
                },
                git_status = {
                    theme = "ivy",
                    prompt_title = "",
                    results_title = "",
                    preview_title = "",
                },
                help_tags = {
                    theme = "ivy",
                    prompt_title = "",
                    results_title = "",
                    preview_title = "",
                },
                quickfix = {
                    theme = "ivy",
                    prompt_title = "",
                    results_title = "",
                    preview_title = "",
                },
            },
        }
        local builtin = require('telescope.builtin')
        vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
        vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
        vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
        vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

        vim.keymap.set('n', '<leader>fd', function()
            builtin.diagnostics({ bufnr = 0 })
        end, { desc = 'Telescope diagnostics' })

        vim.keymap.set('n', '<leader>ft', builtin.quickfix, { desc = 'Telescope quickfix' })
        vim.keymap.set('n', '<leader>fs', builtin.git_status, { desc = 'Telescope git status' })
    end
}
