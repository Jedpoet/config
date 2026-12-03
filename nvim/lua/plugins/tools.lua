return {
    -- Telescope 模糊搜尋（改為按快捷鍵或指令時才懶載入）
    {
        'nvim-telescope/telescope.nvim',
        tag = '0.1.8',
        cmd = 'Telescope',
        dependencies = { 'nvim-lua/plenary.nvim' },
        keys = {
            {
                '<leader>ff',
                function()
                    require('telescope.builtin').find_files()
                end,
                desc = 'Telescope find files',
            },
            {
                '<leader>fb',
                function()
                    require('telescope.builtin').buffers()
                end,
                desc = 'Telescope buffers',
            },
            {
                '<leader>fh',
                function()
                    require('telescope.builtin').help_tags()
                end,
                desc = 'Telescope help tags',
            },
            {
                '<leader>fo',
                function()
                    require('telescope.builtin').oldfiles()
                end,
                desc = 'Telescope oldfiles',
            },
        },
        opts = {},
    },

    -- fzf-lua 搜尋（懶載入）
    {
        'ibhagwan/fzf-lua',
        cmd = 'FzfLua',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {},
        keys = {
            { '<leader>fg', '<cmd>FzfLua grep_curbuf<CR>', desc = 'FzfLua grep current buffer' },
            -- 注意：Windows 上 cwd='/' 會掃描整個 C 槽，若覺得卡可改為 cwd = vim.fn.expand('~')
            {
                '<leader>fa',
                function()
                    require('fzf-lua').files({ cwd = vim.fn.expand('~') })
                end,
                desc = 'FzfLua files (root)',
            },
        },
    },

    -- Yazi 終端檔案管理器
    -- 修正：原本的 <C-Up> 與調整視窗高度快捷鍵衝突，改為 <leader>cy
    {
        'mikavilpas/yazi.nvim',
        cmd = 'Yazi',
        dependencies = {
            { 'nvim-lua/plenary.nvim', lazy = true },
        },
        keys = {
            { '<leader>-', mode = { 'n', 'v' }, '<cmd>Yazi<cr>', desc = 'Open yazi at the current file' },
            { '<leader>cw', '<cmd>Yazi cwd<cr>', desc = 'Open yazi in cwd' },
            { '<leader>cy', '<cmd>Yazi toggle<cr>', desc = 'Resume last yazi session' },
        },
        opts = {
            open_for_directories = false,
            keymaps = {
                show_help = '<f1>',
            },
        },
        init = function()
            vim.g.loaded_netrwPlugin = 1
        end,
    },

    -- 程式碼大綱側欄（修正：移除原本 keymaps.lua 內誤覆蓋 <leader>t 的壞掉函式，且不再修改全域 vim.o.shell）
    {
        'preservim/tagbar',
        cmd = 'TagbarToggle',
        keys = {
            { '<leader>t', '<cmd>TagbarToggle<CR><C-w>l', silent = true, desc = 'Toggle Tagbar' },
        },
    },

    -- AI 輔助（改為懶載入，避免啟動時強制提早載入 which-key 拖慢速度）
    {
        'joshuavial/aider.nvim',
        cmd = { 'AiderOpen', 'AiderBackground', 'AiderAddModifiedFiles' },
        keys = {
            { '<leader>A', desc = 'Aider' },
        },
        opts = {
            auto_manage_context = true,
            default_bindings = true,
            debug = false,
        },
    },
}
