return {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
    },
    config = function()
        -- Apply ivy theme to every pickers selected
        local ivy = {
            theme = "ivy",
            prompt_title = "",
            results_title = "",
            preview_title = "",
        }

        local actions = require("telescope.actions")

        require('telescope').setup {
            defaults = {
                mappings = {
                    i = {
                        ["<esc>"] = actions.close,
                        ["<C-u>"] = false,
                        ["<C-j>"] = actions.move_selection_next,
                        ["<C-k>"] = actions.move_selection_previous,
                    },
                },
            },
            pickers = {
                find_files = ivy,
                git_files = ivy,
                live_grep = ivy,
                buffers = ivy,
                diagnostics = ivy,
                grep_string = ivy,
                help_tags = ivy,
                current_buffer_fuzzy_find = ivy,
                quickfix = ivy,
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
