local opt = vim.opt
local api = vim.api
local keymap = vim.keymap

opt.number = true
opt.clipboard = "unnamedplus"

-- Russian language
opt.langmap = "ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz"
keymap.set("i", "<C-с>", "<C-c>")

-- tabs & indentation
opt.tabstop = 4 -- 4 spaces for tabs (prettier default)
opt.shiftwidth = 4 -- 4 spaces for indent width
opt.softtabstop = 4
opt.expandtab = true -- expand tab to spaces
opt.confirm = true

opt.wrap = true

opt.scrolloff = 8 -- minimum number of lines to keep above and below the cursor
opt.sidescrolloff = 8 --minimum number of columns to keep above and below the cursor

-- search settings
opt.ignorecase = true -- ignore case when searching
opt.smartcase = true -- if you include mixed case in your search, assumes you want case-sensitive

opt.signcolumn = "yes" -- show sign column so that text doesn't shift

-- highlight on yank
api.nvim_create_autocmd("TextYankPost", {
  group = api.nvim_create_augroup("YankHighlight", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- save undo history
opt.undofile = true

-- turn off swapfile
opt.swapfile = false

-- split windows
opt.splitright = true -- split vertical window to the right
opt.splitbelow = true -- split horizontal window to the bottom

-- folding
opt.foldmethod = "indent"
opt.foldlevel = 99
opt.viewoptions = "folds,cursor" -- don't store local options/cwd in views
api.nvim_create_autocmd({"BufWinLeave"}, {
  pattern = {"*.*"},
  desc = "save view (folds), when closing file",
  command = "mkview",
})
api.nvim_create_autocmd({"BufWinEnter"}, {
  pattern = {"*.*"},
  desc = "load view (folds), when opening file",
  command = "silent! loadview"
})

-- decrease update time
opt.updatetime = 250

-- fallback commentstring for built-in gc/gcc
api.nvim_create_autocmd("FileType", {
  callback = function(args)
    if vim.bo[args.buf].commentstring == "" then
      vim.bo[args.buf].commentstring = "# %s"
    end
  end,
})
