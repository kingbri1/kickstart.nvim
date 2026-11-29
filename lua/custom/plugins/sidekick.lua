vim.pack.add({
    "https://github.com/folke/sidekick.nvim",
})

require("sidekick").setup({
    nes = {
        enabled = false,
    },
    cli = {
        win = {
            layout = "right",
            config = function(terminal)
                terminal.opts.split.width =
                    math.floor(vim.o.columns * 0.35)
            end,
        },
    },
})

-- Add file or selected code to AI conversation
vim.keymap.set({ "n", "x" }, "<leader>ai", function()
    require("sidekick.cli").send({ msg = "{this}" })
end, { desc = "Add context to AI" })

vim.keymap.set({ "n", "t" }, "<C-;>", function()
    require("sidekick.cli").focus()
end, { desc = "Switch AI focus" })
