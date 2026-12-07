vim.pack.add({
    "https://github.com/MagicDuck/grug-far.nvim"
})

require('grug-far').setup {
    icons = { enabled = vim.g.have_nerd_font },
    transient = true,
}

vim.keymap.set({ 'n', 'v' }, '<leader>sR', function() require('grug-far').open() end, { desc = '[S]earch and [R]eplace' })
