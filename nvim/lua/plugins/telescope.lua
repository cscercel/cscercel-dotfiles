return {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
    },
    config = function()
        -- Apply ivy theme to every pickers selected
        local function custom_ivy(title)
            return {
                theme = "ivy",
                prompt_title = "",
                results_title = "",
                preview_title = "",
                prompt_prefix = "[" .. title .. "] ",
                layout_config = { height = 0.3 },
            }
        end

        local actions = require("telescope.actions")

        require('telescope').setup {
            defaults = {
                preview = false,
                selection_caret = "",
                entry_prefix = "",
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
                find_files = custom_ivy("Find Files"),
                git_files = custom_ivy("Git Files"),
                live_grep = custom_ivy("Live Grep"),
                buffers = custom_ivy("Buffers"),
                diagnostics = custom_ivy("Diagnostics"),
                grep_string = custom_ivy("Grep String"),
                help_tags = custom_ivy("Help Tags"),
                current_buffer_fuzzy_find = custom_ivy("Search Buffer"),
                quickfix = custom_ivy("Quickfix"),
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
