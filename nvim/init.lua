-- 啟用 Neovim 內建 Lua bytecode 快取，加速啟動
if vim.loader then
    vim.loader.enable()
end

require('config.options')     -- 基礎選項與 leader 鍵（必須在 lazy 之前）
require('config.lazy')        -- lazy.nvim 與 lua/plugins/*.lua
require('config.colorscheme') -- 套用配色主題
require('config.keymaps')     -- 基礎鍵盤映射
require('config.autocmds')    -- 自動指令
