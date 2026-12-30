return {
    "saghen/blink.cmp",
    version = "*",

    opts = {
        keymap = { preset = "default" },

        appearance = {
            nerd_font_variant = "mono",
        },

        completion = {
            menu = {
                auto_show = false,
                draw = {
                    columns = {
                        { "kind_icon" },
                        { "label" },
                        { "kind" }
                    },
                }
            },

        },

        sources = {
            default = { "lsp", "buffer" },
        },
    },
}
