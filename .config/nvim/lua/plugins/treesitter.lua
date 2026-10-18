-- ensure these language parsers are installed
local ensure_installed = {
  "bash",
  "python",
  "snakemake",
  "r",
  "yaml",
  "json",
  "toml",
  "markdown",
  "markdown_inline",
  "dockerfile",
  "gitignore",
  "lua",
  "vim",
  "vimdoc",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  dependencies = {
    "windwp/nvim-ts-autotag",
  },
  config = function()
    require("nvim-treesitter").install(ensure_installed)
    require("nvim-ts-autotag").setup()

    -- enable syntax highlighting and indentation per buffer
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
        if not lang or not pcall(vim.treesitter.start, args.buf, lang) then
          return
        end
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })

    -- incremental selection on top of the built-in `an`/`in` (Nvim 0.12)
    vim.keymap.set("n", "<C-space>", "van", { remap = true, desc = "Init selection" })
    vim.keymap.set("x", "<C-space>", "an", { remap = true, desc = "Increment selection" })
    vim.keymap.set("x", "<bs>", "in", { remap = true, desc = "Decrement selection" })
  end,
}
