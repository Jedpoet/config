return {
    -- LSP 套件管理器
    {
        'williamboman/mason.nvim',
        cmd = 'Mason',
        build = ':MasonUpdate',
        opts = {
            ui = {
                icons = {
                    package_installed = '✓',
                    package_pending = '➜',
                    package_uninstalled = '✗',
                },
            },
        },
    },

    -- Neovim 0.11+ 原生 LSP 設定（使用 vim.lsp.config / vim.lsp.enable，取代已棄用的 lspconfig.setup）
    {
        'neovim/nvim-lspconfig',
        event = { 'BufReadPre', 'BufNewFile' },
        dependencies = {
            'williamboman/mason.nvim',
            'williamboman/mason-lspconfig.nvim',
            'hrsh7th/cmp-nvim-lsp',
        },
        config = function()
            -- 1. 診斷設定（原本在 plugins.lua 與 lsp.lua 重複設定了兩次）
            vim.diagnostic.config({
                virtual_text = false,
                signs = true,
                underline = true,
                update_in_insert = false,
                severity_sort = true,
                float = {
                    focusable = false,
                    style = 'minimal',
                    border = 'rounded',
                    source = 'always',
                    header = '',
                    prefix = '',
                },
            })

            -- 2. LSP 附加時的緩衝區快捷鍵與原生 Inlay Hints（取代 MysticalDevil/inlay-hints.nvim）
            local lsp_group = vim.api.nvim_create_augroup('UserLspConfig', { clear = true })
            vim.api.nvim_create_autocmd('LspAttach', {
                group = lsp_group,
                callback = function(ev)
                    local map_opts = { buffer = ev.buf, noremap = true, silent = true }
                    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, map_opts)
                    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, map_opts)
                    vim.keymap.set('n', 'gr', vim.lsp.buf.references, map_opts)

                    local client = vim.lsp.get_client_by_id(ev.data.client_id)
                    if client and client:supports_method('textDocument/inlayHint') then
                        vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
                    end
                end,
            })

            -- 3. 全域 LSP capabilities（補上原本漏接的 nvim-cmp capabilities）
            local ok_cmp, cmp_nvim_lsp = pcall(require, 'cmp_nvim_lsp')
            if ok_cmp then
                vim.lsp.config('*', {
                    capabilities = cmp_nvim_lsp.default_capabilities(),
                })
            end

            -- 4. 各語言伺服器客製設定（必須在 mason-lspconfig 自動啟用前定義）
            vim.lsp.config('pyright', {
                settings = {
                    pyright = {
                        typeCheckingMode = 'basic',
                    },
                },
            })

            -- 修正：原本 library = nvim_get_runtime_file("", true) 會掃描所有 lazy 插件導致 lua_ls 極度卡頓
            vim.lsp.config('lua_ls', {
                settings = {
                    Lua = {
                        runtime = { version = 'LuaJIT' },
                        diagnostics = { globals = { 'vim' } },
                        workspace = {
                            checkThirdParty = false,
                            library = { vim.env.VIMRUNTIME },
                        },
                        telemetry = { enable = false },
                        hint = { enable = true },
                    },
                },
            })

            -- 修正：合併原本在 plugins.lua 與 lsp.lua 重複設定的 clangd
            vim.lsp.config('clangd', {
                init_options = {
                    fallbackFlags = { '-std=c++20' },
                },
                settings = {
                    clangd = {
                        InlayHints = {
                            Designators = true,
                            Enabled = true,
                            ParameterNames = true,
                            DeducedTypes = true,
                        },
                    },
                },
            })

            vim.lsp.config('tinymist', {
                settings = {
                    formatterMode = 'typstyle',
                    exportPdf = 'onType',
                    semanticTokens = 'disable',
                },
            })

            vim.lsp.config('racket_langserver', {
                cmd = { 'racket', '-l', 'racket-langserver' },
            })

            vim.lsp.config('neocmake', {
                init_options = {
                    format = { enable = true },
                    lint = { enable = true },
                    scan_cmake_in_package = true,
                },
            })

            -- 5. Mason-LSPConfig v2：自動以 vim.lsp.enable() 啟用已安裝的伺服器
            -- 排除 rust_analyzer 避免與 rustaceanvim 衝突
            require('mason-lspconfig').setup({
                ensure_installed = {
                    'lua_ls',
                    'ast_grep',
                    'marksman',
                    'pyright',
                    'ruff',
                    'ts_ls',
                    'svelte',
                    'clangd',
                    'tinymist',
                },
                automatic_enable = {
                    exclude = { 'rust_analyzer' },
                },
            })

            -- 6. 非 Mason 管理的系統伺服器：僅在對應執行檔存在時才啟用，避免找不到執行檔報錯
            local external_servers = {
                { name = 'racket_langserver', bin = 'racket' },
                { name = 'gopls', bin = 'gopls' },
                { name = 'nushell', bin = 'nu' },
                { name = 'neocmake', bin = 'neocmakelsp' },
            }
            for _, server in ipairs(external_servers) do
                if vim.fn.executable(server.bin) == 1 then
                    vim.lsp.enable(server.name)
                end
            end
        end,
    },

    -- Rust 專用增強工具（官方建議 lazy = false，插件本身已做 ft 懶載入）
    {
        'mrcjkb/rustaceanvim',
        version = '^6',
        lazy = false,
    },

    -- 自動格式化：改為儲存前才懶載入，並修正已棄用的 lsp_fallback 選項
    {
        'stevearc/conform.nvim',
        event = { 'BufWritePre' },
        cmd = { 'ConformInfo' },
        opts = {
            formatters_by_ft = {
                rust = { 'rustfmt' },
                lua = { 'stylua' },
                python = { 'black' },
                c = { 'clang_format' },
                cpp = { 'clang_format' },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_format = 'fallback',
            },
        },
    },

    -- LSP 增強 UI（懶載入）
    {
        'nvimdev/lspsaga.nvim',
        event = 'LspAttach',
        cmd = 'Lspsaga',
        keys = {
            { 'gp', '<cmd>Lspsaga peek_definition<CR>', desc = 'Peek function definition' },
        },
        dependencies = {
            'nvim-treesitter/nvim-treesitter',
            'nvim-tree/nvim-web-devicons',
        },
        opts = {
            lightbulb = {
                enable = false,
                sign = false,
                virtual_text = false,
            },
        },
    },

    -- 診斷與符號列表
    {
        'folke/trouble.nvim',
        cmd = 'Trouble',
        opts = {},
        keys = {
            { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Diagnostics (Trouble)' },
            { '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', desc = 'Buffer Diagnostics (Trouble)' },
            { '<leader>cs', '<cmd>Trouble symbols toggle focus=false<cr>', desc = 'Symbols (Trouble)' },
            { '<leader>cl', '<cmd>Trouble lsp toggle focus=false win.position=right<cr>', desc = 'LSP Definitions / references (Trouble)' },
            { '<leader>xL', '<cmd>Trouble loclist toggle<cr>', desc = 'Location List (Trouble)' },
            { '<leader>xQ', '<cmd>Trouble qflist toggle<cr>', desc = 'Quickfix List (Trouble)' },
        },
    },
}
