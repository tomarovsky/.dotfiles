return {
  "saghen/blink.cmp",
  version = "1.*", -- prebuilt fuzzy matcher binary
  event = { "InsertEnter", "CmdlineEnter" },
  dependencies = {
    "nvim-mini/mini.nvim",
    "rafamadriz/friendly-snippets",
  },
  opts = {
    keymap = {
      preset = "enter",
      ["<C-k>"] = { "select_prev", "fallback" },
      ["<C-j>"] = { "select_next", "fallback" },
      ["<C-b>"] = { "scroll_documentation_up", "fallback" },
      ["<C-f>"] = { "scroll_documentation_down", "fallback" },
    },
    snippets = { preset = "mini_snippets" },
    sources = { default = { "lsp", "path", "snippets", "buffer" } },
    completion = {
      list = { selection = { preselect = false } },
      documentation = { auto_show = true },
      ghost_text = { enabled = true },
    },
    signature = { enabled = true },
  },
  config = function(_, opts)
    -- snippets from friendly-snippets; expansion and <Tab>/<S-Tab> jumps go through blink
    local snippets = require("mini.snippets")
    snippets.setup({
      snippets = { snippets.gen_loader.from_lang() },
      mappings = { expand = "", jump_next = "", jump_prev = "" },
    })
    require("blink.cmp").setup(opts)
  end,
}
