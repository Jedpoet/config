return {
    -- 狀態列（原 lua/line.lua）
    {
        'nvim-lualine/lualine.nvim',
        event = 'VeryLazy',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {
            options = {
                icons_enabled = true,
                theme = 'nord',
                component_separators = { left = '', right = '' },
                section_separators = { left = '', right = '' },
                disabled_filetypes = {
                    statusline = { 'dashboard', 'neo-tree' },
                    winbar = {},
                },
                ignore_focus = {},
                always_divide_middle = true,
                always_show_tabline = true,
                globalstatus = false,
                -- 修正：從 100ms 調回 1000ms，大幅降低背景 CPU 佔用與卡頓
                refresh = {
                    statusline = 1000,
                    tabline = 1000,
                    winbar = 1000,
                },
            },
            sections = {
                lualine_a = { 'mode' },
                -- 修正：原本多包了一層 `{ 'branch', 'diff', 'diagnostics' }` 導致 diff 與 diagnostics 失效
                lualine_b = {
                    'branch',
                    'diff',
                    'diagnostics',
                    {
                        function()
                            local bufnr = vim.api.nvim_get_current_buf()
                            local diagnostics = vim.diagnostic.get(bufnr, {
                                severity = vim.diagnostic.severity.ERROR,
                            })
                            if #diagnostics == 0 then
                                return ''
                            end
                            local error_lines = {}
                            for _, diag in ipairs(diagnostics) do
                                table.insert(error_lines, diag.lnum + 1)
                            end
                            return ' ' .. table.concat(error_lines, ', ')
                        end,
                        color = { fg = '#ff5555', gui = 'bold' },
                    },
                },
                lualine_c = {
                    'filename',
                    {
                        function()
                            return vim.bo.modified and '[未儲存]' or '[已儲存]'
                        end,
                        color = function()
                            return { fg = vim.bo.modified and '#ff5555' or '#50fa7b' }
                        end,
                    },
                },
                lualine_x = { 'encoding', 'lsp_status' },
                lualine_y = { 'searchcount', 'progress' },
                lualine_z = { 'location' },
            },
            inactive_sections = {
                lualine_a = {},
                lualine_b = {},
                lualine_c = { 'filename' },
                lualine_x = { 'location' },
                lualine_y = {},
                lualine_z = {},
            },
        },
    },

    -- 分頁列（原 lua/buf.lua）
    {
        'akinsho/bufferline.nvim',
        version = '*',
        event = 'VeryLazy',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        keys = {
            { '<leader>n', '<cmd>BufferLineCycleNext<CR>', silent = true, desc = 'Next buffer' },
            { '<leader>p', '<cmd>BufferLineCyclePrev<CR>', silent = true, desc = 'Previous buffer' },
            { '<leader>g', ':BufferLineGoToBuffer ', desc = 'Go to buffer' },
        },
        opts = {
            options = {
                mode = 'buffers',
                numbers = 'ordinal',
                diagnostics = 'nvim_lsp',
                separator_style = 'slant',
                offsets = {
                    {
                        filetype = 'neo-tree',
                        text = 'File Explorer',
                        highlight = 'Directory',
                        text_align = 'left',
                        separator = true,
                    },
                },
                show_buffer_icons = true,
                show_buffer_close_icons = true,
                show_close_icon = true,
                enforce_regular_tabs = false,
                always_show_bufferline = false,
            },
            highlights = {
                separator = { fg = '#434c5e' },
                separator_selected = { fg = '#434c5e' },
                fill = { bg = '#434c5e' },
                background = { fg = '#bbbbbb' },
                buffer_selected = {
                    fg = '#c0e0ff',
                    bold = true,
                    italic = false,
                },
            },
        },
    },

    -- 檔案樹：改為按 <C-e> 或 :Neotree 時才載入，加速啟動
    {
        'nvim-neo-tree/neo-tree.nvim',
        branch = 'v3.x',
        cmd = 'Neotree',
        keys = {
            {
                '<C-e>',
                function()
                    require('neo-tree.command').execute({ toggle = true })
                end,
                desc = 'Toggle Neo-tree',
            },
        },
        dependencies = {
            'nvim-lua/plenary.nvim',
            'nvim-tree/nvim-web-devicons',
            'MunifTanjim/nui.nvim',
        },
        opts = {},
    },

    -- 縮排輔助線（移除原本重複呼叫的 require('ibl').setup()）
    {
        'lukas-reineke/indent-blankline.nvim',
        main = 'ibl',
        event = { 'BufReadPost', 'BufNewFile' },
        opts = {},
    },

    -- 同字詞高亮：加上延遲與大檔限制避免移動游標時卡頓
    {
        'RRethy/vim-illuminate',
        event = { 'BufReadPost', 'BufNewFile' },
        config = function()
            require('illuminate').configure({
                delay = 200,
                large_file_cutoff = 2000,
                under_cursor = true,
                filetypes_denylist = {
                    'dashboard',
                    'neo-tree',
                    'TelescopePrompt',
                    'Trouble',
                    'lazy',
                    'mason',
                    'help',
                },
            })
        end,
    },

    {
        'folke/which-key.nvim',
        event = 'VeryLazy',
        opts = {},
        keys = {
            {
                '<leader>?',
                function()
                    require('which-key').show({ global = false })
                end,
                desc = 'Buffer Local Keymaps (which-key)',
            },
        },
    },

    -- 通知視窗：修正 level = "TRACE"（原本會彈出大量除錯訊息且 60fps 動畫拖慢效能）
    {
        'rcarriga/nvim-notify',
        event = 'VeryLazy',
        config = function()
            local notify = require('notify')
            notify.setup({
                stages = 'fade',
                timeout = 3000,
                fps = 30,
                render = 'default',
                background_colour = 'Normal',
                max_width = math.floor(vim.o.columns * 0.5),
                max_height = math.floor(vim.o.lines * 0.25),
                level = vim.log.levels.INFO,
            })
            vim.notify = notify
        end,
    },

    -- 美化指令列、訊息與 LSP 浮動文件
    {
        'folke/noice.nvim',
        event = 'VeryLazy',
        dependencies = { 'rcarriga/nvim-notify', 'MunifTanjim/nui.nvim' },
        opts = {
            lsp = {
                override = {
                    ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
                    ['vim.lsp.util.stylize_markdown'] = true,
                    ['cmp.entry.get_documentation'] = true,
                },
                hover = {
                    enabled = true,
                    opts = {
                        border = 'rounded',
                        max_width = math.floor(vim.o.columns * 0.6),
                        max_height = math.floor(vim.o.lines * 0.3),
                    },
                },
                signature = {
                    enabled = true,
                    opts = {
                        border = 'rounded',
                        max_width = math.floor(vim.o.columns * 0.8),
                        max_height = math.floor(vim.o.lines * 0.2),
                    },
                },
                progress = { enabled = true },
                message = { enabled = true },
            },
            routes = {
                {
                    filter = {
                        event = 'notify',
                        find = 'No information available',
                    },
                    opts = { skip = true },
                },
            },
            presets = {
                bottom_search = true,
                command_palette = true,
                long_message_to_split = true,
                inc_rename = false,
                lsp_doc_border = true,
            },
            messages = {
                enabled = true,
                view = 'notify',
                view_error = 'popup',
                view_warn = 'mini',
                view_history = 'split',
                view_search = 'virtualtext',
            },
        },
    },

    -- 右側捲軸條：關閉未安裝的 gitsigns handler，並排除特殊緩衝區避免報錯
    {
        'lewis6991/satellite.nvim',
        event = { 'BufReadPost', 'BufNewFile' },
        opts = {
            current_only = false,
            winblend = 50,
            zindex = 40,
            excluded_filetypes = {
                'dashboard',
                'neo-tree',
                'TelescopePrompt',
                'Trouble',
                'lazy',
                'mason',
                'help',
            },
            width = 2,
            handlers = {
                cursor = {
                    enable = true,
                    symbols = { '⎺', '⎻', '⎼', '⎽' },
                },
                search = { enable = true },
                diagnostic = {
                    enable = true,
                    signs = { '-', '=', '≡' },
                    min_severity = vim.diagnostic.severity.HINT,
                },
                gitsigns = {
                    enable = false, -- 未安裝 gitsigns.nvim
                },
                marks = {
                    enable = true,
                    show_builtins = false,
                    key = 'm',
                },
                quickfix = {
                    signs = { '-', '=', '≡' },
                },
            },
        },
    },

    -- 啟動畫面
    {
        'nvimdev/dashboard-nvim',
        event = 'VimEnter',
        cond = function()
            return vim.fn.argc() == 0
        end,
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {
            theme = 'doom',
            config = {
                header = {
                    '  ',
                    '  ',
                    '########################################################################',
                    '#                                                                      #',
                    '#       ██╗ █████╗ ██████╗ ███████╗██████╗  ██████╗ ███████╗████████╗  #',
                    '#       ██║██╔══██╗██╔══██╗██╔════╝██╔══██╗██╔═══██╗██╔════╝╚══██╔══╝  #',
                    '#       ██║███████║██║  ██║█████╗  ██████╔╝██║   ██║█████╗     ██║     #',
                    '#  ██   ██║██╔══██║██║  ██║██╔══╝  ██╔═══╝ ██║   ██║██╔══╝     ██║     #',
                    '#  ╚█████╔╝██║  ██║██████╔╝███████╗██║     ╚██████╔╝███████╗   ██║     #',
                    '#   ╚════╝ ╚═╝  ╚═╝╚═════╝ ╚══════╝╚═╝      ╚═════╝ ╚══════╝   ╚═╝     #',
                    '#                                                                      #',
                    '########################################################################',
                    '  ',
                    '  ',
                    '  ',
                },
                center = {
                    {
                        icon = '  ',
                        desc = 'Find File',
                        key = 'f',
                        action = 'Telescope find_files',
                    },
                    {
                        icon = '  ',
                        desc = 'Recent Files',
                        key = 'r',
                        action = 'Telescope oldfiles',
                    },
                    {
                        icon = '  ',
                        desc = 'Show Lazy',
                        key = 's',
                        action = 'Lazy',
                    },
                    {
                        icon = '󰗼  ',
                        desc = 'Quit',
                        key = 'q',
                        action = ':q',
                    },
                },
                footer = {
                    'Peace cannot be kept by force.',
                    'It can only be achieved by understanding.',
                },
            },
        },
    },
}
