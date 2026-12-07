local last_cmd = ""

local function run(cmd, buf)
    if not cmd or cmd == "" then return end
    last_cmd = cmd
    -- run inside the original buffer so makeprg and % refer to the right file
    vim.api.nvim_buf_call(buf, function()
        vim.opt_local.makeprg = cmd
        vim.cmd("silent make!")
    end)
end

vim.keymap.set("n", "<leader>r", function()
    local buf = vim.api.nvim_get_current_buf()
    vim.ui.input({ prompt = "Run: ", default = last_cmd, completion = "shellcmd" }, function(cmd)
        run(cmd, buf)
    end)
end, { desc = "Run command into quickfix" })

vim.keymap.set("n", "<leader>R", function()
    run(last_cmd, vim.api.nvim_get_current_buf())
end, { desc = "Repeat last command" })

-- After :make finishes, decide what to show
vim.api.nvim_create_autocmd("QuickFixCmdPost", {
    group = vim.api.nvim_create_augroup("RunQuickfix", { clear = true }),
    pattern = "make",
    callback = function()
        local list = vim.fn.getqflist()
        local valid = vim.tbl_filter(function(e) return e.valid == 1 end, list)
        if #valid > 0 then
            require("telescope.builtin").quickfix()
        elseif #list > 0 then
            -- output exists but errorformat couldn't parse any of it
            vim.notify("Finished, but output wasn't parsed. :copen to read it", vim.log.levels.WARN)
        else
            vim.notify("Build OK", vim.log.levels.INFO)
        end
    end,
})
