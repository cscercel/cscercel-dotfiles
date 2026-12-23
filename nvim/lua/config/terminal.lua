vim.keymap.set("t", "<esc><esc>", "<c-\\><c-n>")

local state = {
    terminal = {
        buf = -1,
        win = -1,
    }
}

local function create_bottom_split(opts)
    opts = opts or {}
    local height = opts.height or math.floor(vim.o.lines * 0.3)

    -- Reuse the buffer if it still exists
    local buf = nil
    if vim.api.nvim_buf_is_valid(opts.buf) then
        buf = opts.buf
    else
        buf = vim.api.nvim_create_buf(false, true)
    end

    local win = vim.api.nvim_open_win(buf, true, {
        split = "below",
        win = -1,
        height = height,
    })

    vim.wo[win].winfixheight = true

    return { buf = buf, win = win }
end

local toggle_terminal = function()
    if not vim.api.nvim_win_is_valid(state.terminal.win) then
        state.terminal = create_bottom_split { buf = state.terminal.buf }
        if vim.bo[state.terminal.buf].buftype ~= "terminal" then
            vim.cmd.terminal()
        end
    else
        vim.api.nvim_win_hide(state.terminal.win)
    end
end

vim.api.nvim_create_user_command("ToggleTerminal", toggle_terminal, {}) -- rename if you like
vim.keymap.set("n", "<leader>tt", toggle_terminal)
