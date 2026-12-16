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
                git_files = {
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
                grep_string = {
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
                current_buffer_fuzzy_find = {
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
        vim.keymap.set('n', '<leader><leader>', builtin.find_files)
        vim.keymap.set('n', '<leader>ff', builtin.git_files)
        vim.keymap.set('n', '<leader>fg', builtin.live_grep)
        vim.keymap.set('n', '<leader>fb', builtin.buffers)
        vim.keymap.set('n', '<leader>fh', builtin.help_tags)
        vim.keymap.set('n', '<leader>fs', builtin.grep_string)
        vim.keymap.set("n", "<leader>/", builtin.current_buffer_fuzzy_find)
        vim.keymap.set('n', '<leader>ft', builtin.quickfix)

        vim.keymap.set('n', '<leader>fd', function()
            builtin.diagnostics({ bufnr = 0 })
        end)
    end
}
