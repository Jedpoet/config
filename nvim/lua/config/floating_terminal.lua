-- 浮動終端機：重複使用同一個 terminal buffer，且不汙染全域 vim.o.shell
local M = {}

local terminal_buf = nil
local terminal_win = nil

local function get_terminal_cmd()
    if vim.fn.has('win32') == 1 and vim.fn.executable('nu') == 1 then
        return 'terminal nu'
    end
    return 'terminal'
end

function M.toggle()
    if terminal_win and vim.api.nvim_win_is_valid(terminal_win) then
        vim.api.nvim_win_close(terminal_win, true)
        terminal_win = nil
        return
    end

    local width = math.floor(vim.o.columns * 0.8)
    local height = math.floor(vim.o.lines * 0.4)
    local row = math.floor((vim.o.lines - height) / 2)
    local col = math.floor((vim.o.columns - width) / 2)

    local is_new = not (terminal_buf and vim.api.nvim_buf_is_valid(terminal_buf))
    if is_new then
        terminal_buf = vim.api.nvim_create_buf(false, true)
    end

    terminal_win = vim.api.nvim_open_win(terminal_buf, true, {
        relative = 'editor',
        width = width,
        height = height,
        row = row,
        col = col,
        style = 'minimal',
        border = 'rounded',
    })

    if is_new then
        vim.cmd(get_terminal_cmd())
    end
end

function M.open_split()
    vim.cmd(get_terminal_cmd())
end

-- 保留全域函式相容性
_G.toggle_terminal = M.toggle

return M
