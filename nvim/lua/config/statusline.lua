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

-- Mode -> { label, color }. Keys are the first character of vim.fn.mode(),
-- so variants like 'no', 'nt', 'ic', 'Rv' collapse into n, i, R.
local modes = {
    n       = { 'N', c.love },
    i       = { 'I', c.foam },
    v       = { 'v', c.iris },
    V       = { 'V', c.iris },
    ['\22'] = { 'B', c.iris }, -- Ctrl-v (visual block)
    s       = { 'S', c.rose },
    S       = { 'S', c.rose },
    ['\19'] = { 'S', c.rose }, -- Ctrl-s (select block)
    c       = { 'C', c.gold },
    R       = { 'R', c.pine },
    r       = { 'R', c.pine },
    ['!']   = { '!', c.love },
    t       = { 'T', c.love },
}

-- Precomputed statusline fragments per mode: '%#StlMode_<byte>#' .. ' X '
local mode_hl = {}
for key, m in pairs(modes) do
    mode_hl[key] = '%#StlMode_' .. key:byte() .. '# ' .. m[1] .. ' '
end

local function set_hl(name, opts)
    vim.api.nvim_set_hl(0, name, vim.tbl_extend('force', { bg = c.surface }, opts))
end

local function setup_highlights()
    set_hl('StatusLine', { fg = c.subtle, bg = c.surface })
    set_hl('StatusLineNC', { fg = c.muted, bg = c.surface })
    set_hl('StlSubtle', { fg = c.subtle })
    for key, m in pairs(modes) do
        set_hl('StlMode_' .. key:byte(), { fg = c.surface, bg = m[2], bold = true })
    end
end

setup_highlights()
vim.api.nvim_create_autocmd('ColorScheme', { callback = setup_highlights })

local function branch()
    -- FugitiveHead() returns '' outside a repo
    if vim.fn.exists('*FugitiveHead') == 0 then return '' end
    local head = vim.fn.FugitiveHead()
    return head ~= '' and (head .. '  ') or ''
end

function _G.Statusline()
    -- Inactive windows get a plain, dim version
    if vim.g.statusline_winid ~= vim.api.nvim_get_current_win() then
        return '%#StatusLineNC# %f %m%r%=%l:%c '
    end

    local key  = vim.fn.mode():sub(1, 1)
    local mode = mode_hl[key] or mode_hl.n

    local enc  = (vim.bo.fileencoding ~= '' and vim.bo.fileencoding or vim.o.encoding):upper()
    local ft   = vim.bo.filetype ~= '' and vim.bo.filetype or 'none'

    return table.concat({
        mode,
        '%#StlSubtle# %f %m%r%h%w',
        '%=',
        branch(),
        ft, '  ',
        enc, '  ',
        '%l:%c  %p%% ',
    })
end

vim.o.statusline = '%!v:lua.Statusline()'
vim.o.showmode = false
