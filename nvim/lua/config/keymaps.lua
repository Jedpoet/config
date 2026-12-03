-- 基礎鍵盤映射（插件專屬快捷鍵改放在各 lua/plugins/*.lua 內以支援懶載入）
local opts = {
    noremap = true,
    silent = true,
}

-----------------
-- Normal mode --
-----------------

-- 視窗導航
vim.keymap.set('n', '<C-h>', '<C-w>h', opts)
vim.keymap.set('n', '<C-j>', '<C-w>j', opts)
vim.keymap.set('n', '<C-k>', '<C-w>k', opts)
vim.keymap.set('n', '<C-l>', '<C-w>l', opts)

-- 注意：映射到 `:` 時不可加 silent = true，否則指令列會延遲顯示
vim.keymap.set('n', '<Space>', ':', { noremap = true })
vim.keymap.set('n', '<C-a>', 'gg0vG$', opts)
vim.keymap.set('n', '<C-v>', 'p', opts)

-- 調整視窗大小
vim.keymap.set('n', '<C-Up>', ':resize -2<CR>', opts)
vim.keymap.set('n', '<C-Down>', ':resize +2<CR>', opts)
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', opts)
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', opts)

-- 終端機（不修改全域 vim.o.shell，避免破壞其他插件）
local term = require('config.floating_terminal')
vim.keymap.set('n', '<leader>r', term.toggle, { noremap = true, silent = true, desc = 'Toggle floating terminal' })
vim.keymap.set('n', '<leader>[', term.open_split, { noremap = true, silent = true, desc = 'Open terminal' })

-- BRAIN.md：一鍵將當前任務歸檔至 notes/complete.md 並加上時間戳記
vim.keymap.set('n', '<leader>dc', function()
    local filename = vim.fn.expand('%:t')
    if filename:lower() ~= 'brain.md' then
        vim.notify('⚠️ 此快捷鍵只能在 BRAIN.md 中使用', vim.log.levels.WARN)
        return
    end

    local line = vim.api.nvim_get_current_line()
    if line:match('^%s*$') then
        vim.notify('空白行，無效操作', vim.log.levels.WARN)
        return
    end

    local completed_line = line:gsub('%- %[ %]', '- [x]')
    local time_stamp = os.date('%Y-%m-%d %H:%M')
    local final_string = completed_line .. ' *(完成於: ' .. time_stamp .. ')*'

    local base_dir = vim.fn.expand('%:p:h')
    local target_path = base_dir .. '/notes/complete.md'
    local file = io.open(target_path, 'a')
    if file then
        file:write(final_string .. '\n')
        file:close()
        vim.api.nvim_del_current_line()
        vim.notify('✅ 任務已歸檔', vim.log.levels.INFO)
    else
        vim.notify('❌ 無法寫入：' .. target_path, vim.log.levels.ERROR)
    end
end, { desc = '將當前任務歸檔' })

-----------------
-- Insert mode --
-----------------

vim.keymap.set('i', 'jk', '<Esc>', opts)
vim.keymap.set('i', '螭鍇', '<Esc>', opts)
vim.keymap.set('i', '惡惡', '<Esc>', opts)
vim.keymap.set('i', ',f', '<Esc>/ <++><CR>:noh<CR>c5l', opts)
vim.keymap.set('i', '<C-v>', '<Esc>pi', opts)

-----------------
-- Visual mode --
-----------------

vim.keymap.set('v', '<', '<gv', opts)
vim.keymap.set('v', '>', '>gv', opts)
