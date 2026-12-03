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
                        surface = "#181616",
                        overlay = "#181616",
                    },
                },
                highlight_groups = {
                    CursorLineNr = { fg = "gold" },
                    Cursor = { fg = "#181616", bg = "#c8c093" },
                },
            })
            vim.cmd("colorscheme rose-pine-moon")
        end
    },
}
