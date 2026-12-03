return {
    {
        'windwp/nvim-autopairs',
        event = 'InsertEnter',
        opts = {},
    },

    {
        'windwp/nvim-ts-autotag',
        event = 'InsertEnter',
        opts = {
            opts = {
                enable_close = true,
                enable_rename = true,
                enable_close_on_slash = false,
            },
        },
    },

    -- 修正：移除 Packer 語法 (opt = true) 及互相矛盾的 lazy = false
    {
        'abecodes/tabout.nvim',
        event = 'InsertCharPre',
        dependencies = {
            'nvim-treesitter/nvim-treesitter',
            'L3MON4D3/LuaSnip',
            'hrsh7th/nvim-cmp',
        },
        opts = {
            tabkey = '<Tab>',
            backwards_tabkey = '<S-Tab>',
            act_as_tab = false,
            act_as_shift_tab = false,
            default_tab = '<C-t>',
            default_shift_tab = '<C-d>',
            enable_backwards = true,
            completion = false,
            tabouts = {
                { open = "'", close = "'" },
                { open = '"', close = '"' },
                { open = '`', close = '`' },
                { open = '<', close = '>' },
                { open = '(', close = ')' },
                { open = '[', close = ']' },
                { open = '{', close = '}' },
            },
            ignore_beginning = true,
            exclude = {},
        },
    },

    {
        'kylechui/nvim-surround',
        version = '^3.0.0',
        event = 'VeryLazy',
        opts = {},
    },

    {
        'numToStr/Comment.nvim',
        event = 'VeryLazy',
        opts = {},
    },

    -- 修正：移除原本 plugins.lua 底部重複呼叫的 require('move').setup({})（原本會把 char.enable 覆蓋回 false）
    {
        'fedepujol/move.nvim',
        opts = {
            char = {
                enable = true,
            },
        },
        keys = {
            { '<A-j>',      ':MoveLine(1)<CR>',   mode = 'n', silent = true, desc = 'Move line down' },
            { '<A-k>',      ':MoveLine(-1)<CR>',  mode = 'n', silent = true, desc = 'Move line up' },
            { '<A-h>',      ':MoveHChar(-1)<CR>', mode = 'n', silent = true, desc = 'Move char left' },
            { '<A-l>',      ':MoveHChar(1)<CR>',  mode = 'n', silent = true, desc = 'Move char right' },
            { '<leader>wf', ':MoveWord(1)<CR>',   mode = 'n', silent = true, desc = 'Move word forward' },
            { '<leader>wb', ':MoveWord(-1)<CR>',  mode = 'n', silent = true, desc = 'Move word backward' },
            { '<A-j>',      ':MoveBlock(1)<CR>',  mode = 'v', silent = true, desc = 'Move block down' },
            { '<A-k>',      ':MoveBlock(-1)<CR>', mode = 'v', silent = true, desc = 'Move block up' },
        },
    },

    -- 改為按下 f/F/t/T 時才懶載入（原本在 keymaps.lua 頂層 require 會拖慢啟動）
    {
        'smoka7/hop.nvim',
        version = '*',
        opts = {
            keys = 'etovxqpdygfblzhckisuran',
        },
        keys = {
            {
                'f',
                function()
                    local hop = require('hop')
                    local directions = require('hop.hint').HintDirection
                    hop.hint_char1({ direction = directions.AFTER_CURSOR, current_line_only = false })
                end,
                mode = { 'n', 'v', 'o' },
                remap = true,
                desc = 'Hop char after cursor',
            },
            {
                'F',
                function()
                    local hop = require('hop')
                    local directions = require('hop.hint').HintDirection
                    hop.hint_char1({ direction = directions.BEFORE_CURSOR, current_line_only = false })
                end,
                mode = { 'n', 'v', 'o' },
                remap = true,
                desc = 'Hop char before cursor',
            },
            {
                't',
                function()
                    local hop = require('hop')
                    local directions = require('hop.hint').HintDirection
                    hop.hint_char1({ direction = directions.AFTER_CURSOR, current_line_only = false, hint_offset = 1 })
                end,
                mode = { 'n', 'v', 'o' },
                remap = true,
                desc = 'Hop till char after cursor',
            },
            {
                'T',
                function()
                    local hop = require('hop')
                    local directions = require('hop.hint').HintDirection
                    hop.hint_char1({ direction = directions.BEFORE_CURSOR, current_line_only = false, hint_offset = -1 })
                end,
                mode = { 'n', 'v', 'o' },
                remap = true,
                desc = 'Hop till char before cursor',
            },
        },
    },

    {
        'mg979/vim-visual-multi',
        event = 'VeryLazy',
    },

    {
        'gcmt/wildfire.vim',
        event = 'VeryLazy',
    },

    -- 修正：改為 BufReadPre 正確懶載入，移除底部強制啟動的 require
    {
        'ethanholz/nvim-lastplace',
        event = 'BufReadPre',
        opts = {
            lastplace_ignore_buftype = { 'quickfix', 'nofile', 'help' },
            lastplace_ignore_filetype = {
                'gitcommit',
                'gitrebase',
                'svn',
                'hgcommit',
            },
            lastplace_open_folds = true,
        },
    },

    {
        'ibhagwan/smartyank.nvim',
        event = { 'BufReadPost', 'BufNewFile' },
        opts = {},
    },

    {
        "svampkorg/moody.nvim",
        event = { "ModeChanged", "BufWinEnter", "WinEnter" },
        opts = {
            extend = {
                line_number = false,
            },
            blends = {
                normal = 0.0,
                insert = 0.6,
                visual = 0.3,
                operator = 0.4,
                command = 0.0,
                replace = 0.4,
            },
            colors = {
                normal = "#88C0D0",
                insert = "#434c5e",
                visual = "#88C0D0",
                operator = "#c75c6a",
                command = "#88C0D0",
                replace = "#c75c6a",
            },
            disabled_filetypes = { "NvimTree", "neo-tree", "lazy", "mason", "TelescopePrompt" },
            recording = {
                enabled = false,
            },
        },
    } }
