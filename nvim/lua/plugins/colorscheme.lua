return {
    -- 目前啟用的主題（nordfox）
    {
        'EdenEast/nightfox.nvim',
        lazy = false,
        priority = 1000,
    },

    -- 備用主題：設為 lazy = true，僅在執行 :colorscheme 切換時載入
    {
        'catppuccin/nvim',
        name = 'catppuccin',
        lazy = true,
    },
    {
        'nordtheme/vim',
        lazy = true,
    },
    {
        'zacanger/angr.vim',
        lazy = true,
    },
}
