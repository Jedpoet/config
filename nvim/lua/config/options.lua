-- Neovim 基礎選項設定 (`:h <option>` 可查詢各選項說明)

-- Leader 鍵必須在載入 lazy.nvim 之前設定
vim.g.mapleader = '['
vim.g.maplocalleader = ','

-- 剪貼簿、顏色、補全、滑鼠
vim.opt.clipboard = 'unnamedplus'
vim.opt.termguicolors = true
vim.opt.completeopt = { 'menu', 'menuone', 'noselect' }
vim.opt.mouse = 'a'

-- 縮排設定
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- 介面設定
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.linebreak = true
vim.opt.scrolloff = 5
vim.opt.cursorline = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.showmode = false

-- 折疊設定
vim.opt.foldcolumn = '1'
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true

-- 搜尋設定
vim.opt.incsearch = true
vim.opt.hlsearch = false
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- CursorHold 觸發延遲（毫秒）
vim.opt.updatetime = 500

-- 檔案類型覆寫（使用 Neovim 內建 API，取代已停止維護的 filetype.nvim）
vim.filetype.add({
    extension = {
        h = 'cpp',
    },
})

-- Python Provider（僅在虛擬環境存在時指定，避免其他環境報錯）
local python_path = vim.fn.stdpath('config') .. '/.venv/Scripts/python.exe'
if vim.fn.filereadable(python_path) == 1 then
    vim.g.python3_host_prog = python_path
end

-- Neovide GUI 設定
if vim.g.neovide then
    vim.o.guifont = 'Firacode Nerd Font:h13'
    vim.g.neovide_remember_window_size = true
    vim.g.neovide_hide_mouse_when_typing = true
    vim.g.neovide_cursor_animation_length = 0.13
    vim.g.neovide_scroll_animation_length = 0.1
    vim.g.neovide_cursor_vfx_mode = 'pixiedust'
    vim.g.neovide_cursor_vfx_particle_lifetime = 1.5
    vim.g.neovide_cursor_vfx_particle_density = 10.0
    vim.o.winblend = 80
    vim.o.pumblend = 80
    vim.g.neovide_input_ime = false

    local neovide_group = vim.api.nvim_create_augroup('NeovideIME', { clear = true })
    vim.api.nvim_create_autocmd('InsertEnter', {
        group = neovide_group,
        callback = function()
            vim.g.neovide_input_ime = true
        end,
    })
    vim.api.nvim_create_autocmd('InsertLeave', {
        group = neovide_group,
        callback = function()
            vim.g.neovide_input_ime = false
        end,
    })
end
