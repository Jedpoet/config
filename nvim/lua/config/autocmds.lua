-- 集中管理所有自動指令，避免重複註冊

-- 游標停留時顯示診斷浮動視窗
local diag_group = vim.api.nvim_create_augroup('DiagnosticFloat', { clear = true })
vim.api.nvim_create_autocmd('CursorHold', {
    group = diag_group,
    callback = function()
        vim.diagnostic.open_float(nil, { focus = false, scope = 'cursor' })
    end,
})

-- 終端機快捷鍵
local term_group = vim.api.nvim_create_augroup('TerminalKeymaps', { clear = true })
vim.api.nvim_create_autocmd('TermOpen', {
    group = term_group,
    pattern = '*',
    callback = function(ev)
        vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { buffer = ev.buf })
        vim.keymap.set('t', 'jk', [[<C-\><C-n>]], { buffer = ev.buf })
        vim.keymap.set('n', 'x', '<cmd>bd!<CR>', { buffer = ev.buf })
    end,
})

-- Markdown 專屬快捷鍵
local md_group = vim.api.nvim_create_augroup('MarkdownKeymaps', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
    group = md_group,
    pattern = 'markdown',
    callback = function(ev)
        local mar = { buffer = ev.buf, noremap = true, silent = true }
        vim.keymap.set('n', '<leader>m', '<cmd>MarkdownPreviewToggle<CR>', mar)
        vim.keymap.set('i', '$', '$ <++>$ <++><Esc>F$hhhhhi', mar)
        vim.keymap.set(
            'i',
            ',t',
            '| <tt> |  <++> | <++><CR>| ---- | ---- |<CR>|  <++> |  <++> | <++><Esc>/<tt><CR>:noh<CR>c4l',
            mar
        )
        vim.keymap.set('i', '.t', ' <tt> |  <++><Esc>/<tt><CR>:noh<CR>c4l', mar)
        vim.keymap.set(
            'i',
            ',c',
            '$\\begin{cases}<CR><tt>\\\\<CR> <++>\\\\ <++><CR>\\end{cases}$<CR> <++><Esc>/<tt><CR>:noh<CR>c4l',
            mar
        )
        vim.keymap.set('i', ',b', "<font color='#3D90D7'><tt></font><Esc>/<tt><CR>:noh<CR>c4l", mar)
        vim.keymap.set(
            'i',
            ',m',
            '$\\left[\\begin{matrix}<CR><tt>\\\\<CR> <++>\\\\ <++><CR>\\end{matrix}\\right]$<CR> <++><Esc>/<tt><CR>:noh<CR>c4l',
            mar
        )
        vim.keymap.set('i', ',l', '[<tt>]( <++>) <++><Esc>/<tt><CR>:noh<CR>c4l', mar)
        -- 修正：加上 buffer = ev.buf，避免覆蓋所有檔案的 <CR>（原本會破壞 nvim-cmp 與 autopairs）
        vim.keymap.set('i', '<CR>', function()
            local line = vim.api.nvim_get_current_line()
            if line:match('|%s*$') then
                return '<CR>|'
            end
            return '<CR>'
        end, { buffer = ev.buf, expr = true, noremap = true })
    end,
})

-- Typst 專屬快捷鍵
local typst_group = vim.api.nvim_create_augroup('TypstKeymaps', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
    group = typst_group,
    pattern = 'typst',
    callback = function(ev)
        vim.keymap.set('n', '<leader>m', '<cmd>TypstPreview<CR>', {
            buffer = ev.buf,
            noremap = true,
            silent = true,
            desc = 'Toggle Typst Preview',
        })
    end,
})
