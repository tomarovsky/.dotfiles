return {
  "Wansmer/treesj",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  -- default <leader>s / <leader>j would clash with the splits and REPL groups
  opts = { use_default_keymaps = false },
  keys = {
    { "<leader>m", function() require("treesj").toggle() end, desc = "Split/join block" },
  },
}
