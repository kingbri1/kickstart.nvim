vim.pack.add({
    "https://github.com/akinsho/toggleterm.nvim",
})

require("toggleterm").setup({
    direction = "float",
    open_mapping = [[<C-`>]],
    start_in_insert = true,
    persist_mode = true,
    shade_terminals = false,
    float_opts = {
        border = "rounded",
        width = function()
            return math.floor(vim.o.columns * 0.85)
        end,
        height = function()
            return math.floor(vim.o.lines * 0.80)
        end,
        winblend = 0,
    },
})
