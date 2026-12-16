-- Rose Pine Moon accents on a Kanagawa Dragon background
local c = {
    surface = '#1D1C19',
    muted   = '#6e6a86',
    subtle  = '#908caa',
    love    = '#eb6f92',
    gold    = '#f6c177',
    rose    = '#ea9a97',
    pine    = '#3e8fb0',
    foam    = '#9ccfd8',
    iris    = '#c4a7e7',
}

vim.o.laststatus = 3

-- Built from codepoints so the private-use glyphs can't get lost in copy-paste
local branch_icon = vim.fn.nr2char(0xE725) -- nf-dev-git_branch

-- Mode -> color. Keys are the first character of vim.fn.mode(),
-- so variants like 'no', 'nt', 'ic', 'Rv' collapse into n, i, R.
local modes = {
    n       = c.rose,
    i       = c.foam,
    v       = c.iris,
    V       = c.iris,
    ['\22'] = c.iris, -- Ctrl-v (visual block)
    s       = c.iris,
    S       = c.iris,
    ['\19'] = c.iris, -- Ctrl-s (select block)
    c       = c.love,
    R       = c.pine,
    r       = c.pine,
    ['!']   = c.gold,
    t       = c.gold,
}

local function set_hl(name, opts)
    vim.api.nvim_set_hl(0, name, vim.tbl_extend('force', { bg = c.surface }, opts))
end

local function setup_highlights()
    set_hl('StatusLine', { fg = c.subtle })
    set_hl('StatusLineNC', { fg = c.muted })
    set_hl('StlSubtle', { fg = c.subtle })
    set_hl('StlMod', { fg = c.gold, bold = true })
    for key, color in pairs(modes) do
        set_hl('StlBar_' .. key:byte(), { fg = color })
    end
end

setup_highlights()
vim.api.nvim_create_autocmd('ColorScheme', { callback = setup_highlights })

-- Precomputed bar fragment per mode
local mode_bar = {}
for key in pairs(modes) do
    mode_bar[key] = '%#StlBar_' .. key:byte() .. '#▊'
end

-- Human-readable size of the current buffer's file on disk
local function filesize()
    local path = vim.api.nvim_buf_get_name(0)
    if path == '' then return '' end
    local bytes = vim.fn.getfsize(path)
    if bytes < 0 then return '' end -- unreadable or doesn't exist yet

    local size
    if bytes < 1024 then
        size = bytes .. 'B'
    elseif bytes < 1024 * 1024 then
        size = string.format('%.1fK', bytes / 1024)
    elseif bytes < 1024 * 1024 * 1024 then
        size = string.format('%.1fM', bytes / (1024 * 1024))
    else
        size = string.format('%.1fG', bytes / (1024 * 1024 * 1024))
    end
    return size .. '  '
end

local function branch()
    -- FugitiveHead() returns '' outside a repo
    if vim.fn.exists('*FugitiveHead') == 0 then return '' end
    local head = vim.fn.FugitiveHead()
    if head == '' then return '' end
    return branch_icon .. ' ' .. head:gsub('%%', '%%%%') .. '  '
end

local function ft_icon()
    local ok, devicons = pcall(require, 'nvim-web-devicons')
    if not ok then return '' end
    local icon = devicons.get_icon(vim.fn.expand('%:t'), vim.fn.expand('%:e'), { default = true })
    return icon and (icon .. ' ') or ''
end

function _G.Statusline()
    if vim.g.statusline_winid ~= vim.api.nvim_get_current_win() then
        return '%#StatusLineNC# %f %m%r%=%l:%c '
    end

    local key = vim.fn.mode():sub(1, 1)
    local bar = mode_bar[key] or mode_bar.n

    local enc = (vim.bo.fileencoding ~= '' and vim.bo.fileencoding or vim.o.encoding):upper()
    local ft  = vim.bo.filetype ~= '' and vim.bo.filetype or 'none'
    local ff  = vim.bo.fileformat

    return table.concat({
        bar,
        '%#StlSubtle# ',
        filesize(),
        '%<%f %m%r%h%w', '  ',
        '%l:%c  %p%%',
        '%=',
        ft_icon(), ft, '  ',
        enc, '  ',
        ff, '  ',
        branch(),
        bar,
    })
end

vim.o.statusline = '%!v:lua.Statusline()'
