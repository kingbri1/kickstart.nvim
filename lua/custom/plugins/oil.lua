vim.pack.add({
    "https://github.com/stevearc/oil.nvim",
    "https://github.com/refractalize/oil-git-status.nvim",
    "https://github.com/JezerM/oil-lsp-diagnostics.nvim",
})

require("oil").setup({
    view_options = {
        show_hidden = true,
    },
    win_options = {
        signcolumn = "yes:2",
    },
})

require("oil-git-status").setup({
  show_ignored = true, -- show files that match gitignore with !!
  symbols = { -- customize the symbols that appear in the git status columns
    index = {
      ["!"] = "!",
      ["?"] = "?",
      ["A"] = "A",
      ["C"] = "C",
      ["D"] = "D",
      ["M"] = "M",
      ["R"] = "R",
      ["T"] = "T",
      ["U"] = "U",
      [" "] = " ",
    },
    working_tree = {
      ["!"] = "!",
      ["?"] = "?",
      ["A"] = "A",
      ["C"] = "C",
      ["D"] = "D",
      ["M"] = "M",
      ["R"] = "R",
      ["T"] = "T",
      ["U"] = "U",
      [" "] = " ",
    },
  },
})

require("oil-lsp-diagnostics").setup({})
