return {
  "nvim-mini/mini.nvim",
  version = false,
  lazy = false,
  priority = 900, -- after the colorscheme, before plugins that need icons
  config = function()
    -- icons for every plugin that expects nvim-web-devicons
    require("mini.icons").setup()
    MiniIcons.mock_nvim_web_devicons()

    -- text objects: a = argument, f = function call, q = quotes, b = brackets
    local ai = require("mini.ai")
    ai.setup({
      custom_textobjects = {
        -- treat spaces around `,` as part of separator: `daa` on `g(1, 2)` gives `g(2)`
        a = ai.gen_spec.argument({ separator = "%s*,%s*" }),
      },
      mappings = {
        -- keep built-in treesitter `an`/`in` (used by <C-space>/<BS>)
        around_next = "aN",
        inside_next = "iN",
        around_last = "aL",
        inside_last = "iL",
      },
    })

    -- vim-surround style keys: ys{motion}{char}, yss, ds{char}, cs{old}{new}, S in visual
    require("mini.surround").setup({
      mappings = {
        add = "ys",
        delete = "ds",
        find = "",
        find_left = "",
        highlight = "",
        replace = "cs",
        suffix_last = "",
        suffix_next = "",
      },
      search_method = "cover_or_next",
    })
    vim.keymap.del("x", "ys")
    vim.keymap.set("x", "S", [[:<C-u>lua MiniSurround.add('visual')<CR>]], { silent = true, desc = "Surround selection" })
    vim.keymap.set("n", "yss", "ys_", { remap = true, desc = "Surround line" })

    require("mini.pairs").setup()
    require("mini.move").setup() -- <M-h/j/k/l> moves line or selection
    require("mini.bufremove").setup()
    require("mini.trailspace").setup()
    require("mini.cursorword").setup()
    require("mini.notify").setup() -- also replaces vim.notify

    local hipatterns = require("mini.hipatterns")
    hipatterns.setup({
      highlighters = {
        fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "MiniHipatternsFixme" },
        hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "MiniHipatternsHack" },
        todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
        note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "MiniHipatternsNote" },
        hex_color = hipatterns.gen_highlighter.hex_color(),
      },
    })

    -- current indent scope; `ii`/`ai` text objects, `[i`/`]i` jumps
    local indentscope = require("mini.indentscope")
    indentscope.setup({
      symbol = "┊",
      draw = { delay = 50, animation = indentscope.gen_animation.none() },
    })

    require("mini.statusline").setup() -- git branch/diff come from gitsigns
    require("mini.tabline").setup()

    -- `cd` to project root (.git, Makefile, ...) of the current buffer
    require("mini.misc").setup()
    MiniMisc.setup_auto_root()

    -- picker for vim.ui.select (code actions, model choice in claudecode, ...)
    require("mini.pick").setup({
      mappings = {
        move_down = "<C-j>",
        move_up = "<C-k>",
      },
    })
    vim.ui.select = MiniPick.ui_select

    local group = vim.api.nvim_create_augroup("user_mini", { clear = true })
    local function disable_decorations(args)
      vim.b[args.buf].miniindentscope_disable = true
      vim.b[args.buf].minicursorword_disable = true
    end
    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = { "help", "NvimTree", "lazy", "mason", "trouble" },
      callback = disable_decorations,
    })
    vim.api.nvim_create_autocmd("TermOpen", { group = group, callback = disable_decorations })

    local keymap = vim.keymap
    keymap.set("n", "<C-S-x>", function() MiniBufremove.delete() end, { desc = "Close tab" })
    keymap.set("n", "<leader>iw", function()
      MiniTrailspace.trim()
      MiniTrailspace.trim_last_lines()
    end, { desc = "Trim trailing whitespace" })
    keymap.set("n", "<leader>sz", function() MiniMisc.zoom() end, { desc = "Zoom split" })
  end,
}
