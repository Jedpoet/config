return {
    -- Markdown 即時預覽（合併原 lua/markdown.lua）
    {
        'iamcco/markdown-preview.nvim',
        cmd = { 'MarkdownPreviewToggle', 'MarkdownPreview', 'MarkdownPreviewStop' },
        ft = { 'markdown' },
        build = 'cd app && yarn install',
        init = function()
            vim.g.mkdp_filetypes = { 'markdown' }
            vim.g.mkdp_auto_start = 0
            vim.g.mkdp_auto_close = 1
            vim.g.mkdp_images_path = '~/blog'
            vim.g.mkdp_markdown_css = ''
        end,
    },

    -- Markdown 表格自動對齊（改為僅開 markdown 時載入）
    {
        'Kicamon/markdown-table-mode.nvim',
        ft = { 'markdown' },
        config = function()
            require('markdown-table-mode').setup()
            local mtm_group = vim.api.nvim_create_augroup('MarkdownTableModeUser', { clear = true })
            vim.api.nvim_create_autocmd('User', {
                group = mtm_group,
                pattern = 'TableModeRealign',
                command = [[silent! %s/| \zs\ze |/<++>/g]],
            })
        end,
    },

    -- Markdown 列表自動補全
    -- 修正：Vimscript 插件的 vim.g 設定必須放在 init（而非 config），且修正 bullets_custom_mappins 拼字錯誤
    {
        'bullets-vim/bullets.vim',
        ft = { 'markdown', 'text' },
        init = function()
            vim.g.bullets_enabled_file_types = { 'markdown' }
            vim.g.bullets_outline_levels = { 'num', 'ABC', 'abc', 'std-', 'std+', 'std*', 'chk' }
            vim.g.bullets_custom_mappings = {
                { 'nmap', 'o', '<Plug>(bullets-newline)' },
            }
        end,
    },

    -- Typst 即時預覽（瀏覽器即時同步，Windows 友善）
    {
        'chomosuke/typst-preview.nvim',
        ft = { 'typst' },
        cmd = { 'TypstPreview', 'TypstPreviewToggle', 'TypstPreviewStop', 'TypstPreviewUpdate' },
        version = '1.*',
        opts = {},
    },

    -- Racket / Scheme / Lisp REPL
    {
        'Olical/conjure',
        ft = { 'racket', 'scheme', 'lisp', 'clojure' },
        init = function()
            vim.g['conjure#filetype#scheme'] = 'conjure.client.racket.stdio'
        end,
    },
}
