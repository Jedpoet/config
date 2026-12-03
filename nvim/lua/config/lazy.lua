-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local out = vim.fn.system({
        'git',
        'clone',
        '--filter=blob:none',
        'https://github.com/folke/lazy.nvim.git',
        '--branch=stable',
        lazypath,
    })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { 'Failed to clone lazy.nvim:\n', 'ErrorMsg' },
            { out, 'WarningMsg' },
        }, true, {})
    end
end
vim.opt.rtp:prepend(lazypath)

-- 自動載入 lua/plugins/*.lua 底下所有插件模組
require('lazy').setup({
    spec = {
        { import = 'plugins' },
    },
    rocks = {
        enabled = false, -- 目前無任何插件需要 luarocks，關閉以避免不必要的檢查與報錯
    },
    checker = {
        enabled = false, -- 不在背景自動檢查更新，避免啟動或編輯時卡頓
    },
    change_detection = {
        notify = false,
    },
})
