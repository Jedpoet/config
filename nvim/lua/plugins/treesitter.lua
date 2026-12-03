return {
    {
        'nvim-treesitter/nvim-treesitter',
        event = { 'BufReadPost', 'BufNewFile' },
        cmd = { 'TSUpdate', 'TSInstall', 'TSUninstall' },
        build = ':TSUpdate',
        config = function()
            require('nvim-treesitter.configs').setup({
                ensure_installed = {
                    'c',
                    'cpp',
                    'rust',
                    'python',
                    'lua',
                    'vim',
                    'html',
                    'css',
                    'typescript',
                    'svelte',
                    'nu',
                    'tsx',
                    'javascript',
                    'markdown',
                    'markdown_inline',
                    'typst',
                },
                sync_install = false,
                auto_install = false,
                highlight = { enable = true },
                indent = { enable = true },
            })
        end,
    },

    -- 頂部顯示目前所在函式/區塊上下文
    -- 修正：移除原本在 on_attach 內錯誤 monkey-patch context.get_text 的程式碼（原本每次開檔都會遞迴包裝並報錯）
    {
        'nvim-treesitter/nvim-treesitter-context',
        event = { 'BufReadPost', 'BufNewFile' },
        dependencies = { 'nvim-treesitter/nvim-treesitter' },
        opts = {
            enable = true,
            max_lines = 5,
            trim_scope = 'outer',
            mode = 'cursor',
            zindex = 20,
        },
    },
}
