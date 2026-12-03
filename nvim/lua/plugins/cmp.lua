return {
    -- LSP 補全能力（被 lsp.lua require 時自動載入，不強制提早載入整套 nvim-cmp）
    {
        'hrsh7th/cmp-nvim-lsp',
        lazy = true,
    },

    -- 自動補全引擎：改為進入 Insert 模式時才懶載入
    {
        'hrsh7th/nvim-cmp',
        event = 'InsertEnter',
        dependencies = {
            { 'L3MON4D3/LuaSnip', version = 'v2.*' },
            'onsails/lspkind.nvim',
            'hrsh7th/cmp-nvim-lsp',
            'hrsh7th/cmp-buffer',
            'hrsh7th/cmp-path',
        },
        config = function()
            local luasnip = require('luasnip')
            local cmp = require('cmp')

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
                    ['<C-f>'] = cmp.mapping.scroll_docs(4),

                    -- Enter 確認補全，未顯示選單時換行
                    ['<CR>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.confirm({ select = true })
                        else
                            fallback()
                        end
                    end, { 'i', 's' }),

                    -- Tab：選下一個補全 -> 跳下一個 snippet 節點 -> 交由預設/tabout 處理
                    ['<Tab>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luasnip.jumpable(1) then
                            luasnip.jump(1)
                        else
                            fallback()
                        end
                    end, { 'i', 's' }),

                    ['<S-Tab>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        elseif luasnip.jumpable(-1) then
                            luasnip.jump(-1)
                        else
                            fallback()
                        end
                    end, { 'i', 's' }),
                }),

                formatting = {
                    fields = { 'abbr', 'menu' },
                    format = function(entry, vim_item)
                        vim_item.menu = ({
                            nvim_lsp = '[Lsp]',
                            luasnip = '[Luasnip]',
                            buffer = '[File]',
                            path = '[Path]',
                        })[entry.source.name]
                        return vim_item
                    end,
                },

                sources = cmp.config.sources({
                    { name = 'nvim_lsp' },
                    { name = 'buffer' },
                    { name = 'path' },
                }),
            })
        end,
    },
}
