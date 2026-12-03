return {
    -- 小遊戲與趣味插件：全部改為使用指令或快捷鍵時才載入，零啟動開銷
    {
        'seandewar/nvimesweeper',
        cmd = 'Nvimesweeper',
    },

    {
        'jim-fx/sudoku.nvim',
        cmd = 'Sudoku',
        opts = {},
    },

    {
        'tamton-aquib/duck.nvim',
        keys = {
            {
                '<leader>dd',
                function()
                    require('duck').hatch('ඞ')
                end,
                desc = 'Duck hatch',
            },
            {
                '<leader>dk',
                function()
                    require('duck').cook('ඞ')
                end,
                desc = 'Duck cook',
            },
            {
                '<leader>da',
                function()
                    require('duck').cook_all()
                end,
                desc = 'Duck cook all',
            },
        },
    },
}
