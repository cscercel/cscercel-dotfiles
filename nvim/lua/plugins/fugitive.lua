return {
    "tpope/vim-fugitive",
    lazy = false,

    config = function()
        vim.keymap.set("n", "<leader>gs", vim.cmd.Git)

        -- Remove LSP from statusline and add fugitive branch
        vim.o.statusline = "%<%f %h%w%m%r%=%{FugitiveHead()} %l,%c%V"
    end
}
