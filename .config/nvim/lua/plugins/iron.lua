-- send code to IPython/R REPL; `# %%` splits code into cells
return {
  "Vigemus/iron.nvim",
  cmd = { "IronRepl", "IronRestart", "IronFocus", "IronHide" },
  keys = {
    { "<leader>jr", "<cmd>IronRepl<cr>", desc = "Toggle REPL" },
    { "<leader>jR", "<cmd>IronRestart<cr>", desc = "Restart REPL" },
    { "<leader>jF", "<cmd>IronFocus<cr>", desc = "Focus REPL" },
    { "<leader>jj", mode = { "n", "v" }, desc = "Send motion/selection" },
    { "<leader>jl", desc = "Send line" },
    { "<leader>jb", desc = "Send cell" },
    { "<leader>jn", desc = "Send cell and move" },
    { "<leader>jf", desc = "Send file" },
    { "<leader>ji", desc = "Interrupt REPL" },
    { "<leader>jc", desc = "Clear REPL" },
    { "<leader>jq", desc = "Quit REPL" },
  },
  config = function()
    local common = require("iron.fts.common")
    local python = vim.fn.executable("ipython") == 1 and { "ipython", "--no-autoindent" } or { "python3" }

    require("iron.core").setup({
      config = {
        scratch_repl = true,
        repl_definition = {
          python = { command = python, format = common.bracketed_paste_python, block_dividers = { "# %%", "#%%" } },
          r = { command = { "R", "--no-save" }, block_dividers = { "# %%", "#%%" } },
        },
        repl_open_cmd = require("iron.view").split.vertical.botright(0.4),
      },
      keymaps = {
        send_motion = "<leader>jj",
        visual_send = "<leader>jj",
        send_line = "<leader>jl",
        send_code_block = "<leader>jb",
        send_code_block_and_move = "<leader>jn",
        send_file = "<leader>jf",
        interrupt = "<leader>ji",
        clear = "<leader>jc",
        exit = "<leader>jq",
      },
      highlight = { italic = true },
      ignore_blank_lines = true,
    })
  end,
}
