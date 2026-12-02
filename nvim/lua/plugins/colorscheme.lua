return {
    {
        "rose-pine/neovim",
        name = "rose-pine",
        config = function()
            require('rose-pine').setup({
                styles = {
                    bold = false,
                    italic = false,
                    transparency = false,
                },

                -- My own palette overrides
                palette = {
                    moon = {
                        base = "#181616",
                    },
                },
                highlight_groups = {
                    CursorLineNr = { fg = "gold" },
                    Cursor = { fg = "#181616", bg = "#c8c093" },

                    -- Statusline
                    StatusLine = {
                        bg = "#181616",
                    },
                    StatusLineNC = {
                        bg = "#181616",
                    },
                },
            })
            vim.cmd("colorscheme rose-pine-moon")
        end
    },
}
