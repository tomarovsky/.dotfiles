return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 500
  end,
  opts = {
    spec = {
      { "<leader>a", group = "Claude Code" },
      { "<leader>c", group = "Code" },
      { "<leader>e", group = "Explorer" },
      { "<leader>f", group = "Find" },
      { "<leader>h", group = "Git hunks" },
      { "<leader>i", group = "Format" },
      { "<leader>j", group = "REPL" },
      { "<leader>l", group = "LazyGit" },
      { "<leader>r", group = "LSP" },
      { "<leader>s", group = "Splits" },
      { "<leader>x", group = "Trouble" },
    },
  },
}
