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
                draw = {
                    columns = {
                        { "kind_icon" },
                        { "label",    "label_description", gap = 1 },
                        { "kind" },
                    },
                },
            },
        },

        sources = {
            default = { "lsp", "buffer" },
        },
    },
}
