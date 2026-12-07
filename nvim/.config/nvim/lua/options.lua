local opt = vim.opt
local o = vim.o
local g = vim.g

vim.cmd.colorscheme "base16"

-- enable localconfig
o.exrc = true

-- Autocompletion
o.complete = "o,.,b,u,f"
-- opt.autocomplete = true
o.completeopt = "menu,menuone,noinsert,noinsert,popup,fuzzy,preview"
o.wildoptions = "pum,tagfile,fuzzy"
o.pumborder = "single"
o.pumheight = 10
o.pummaxwidth = 60

-- Cosmetics
-- o.termguicolors = true
o.showmode = false
o.cursorline = true
o.cursorlineopt = "both"
o.cursorcolumn = true
o.winborder = "bold"
opt.listchars = { space = "·", tab = "> ", eol = "$" }

-- Numbers
o.number = true
o.numberwidth = 4
o.relativenumber = true
o.ruler = false

-- Indenting
o.expandtab = true
o.autoindent = true
o.smartindent = true
o.breakindent = true
o.tabstop = 8
o.softtabstop = 4
o.shiftwidth = 4

opt.fillchars = { eob = " " }
o.ignorecase = true
o.smartcase = true
o.mouse = "a"
o.jumpoptions = "stack,view"

o.formatoptions = "cjnqrt"

-- Text wrap
o.wrap = true
o.linebreak = true

-- Fold
o.foldenable = true
o.foldlevel = 99
o.foldmethod = "expr"
o.foldexpr = "v:lua.vim.treesitter.foldexpr()"

-- Grep
o.grepprg = "rg --field-match-separator \" : \" --vimgrep "
o.grepformat = "%f : %l : %c : %m"

-- Misc
o.clipboard = "unnamedplus"

o.spelllang = "it,en_us"

o.conceallevel = 2

-- Preview substitutions live, as you type!
o.inccommand = 'split'

o.signcolumn = "yes"
o.splitbelow = true
o.splitright = true
o.timeoutlen = 400
o.undofile = true
o.swapfile = false

-- interval for writing swap file to disk, also used by gitsigns
o.updatetime = 250

-- -- disable nvim intro
-- option.shortmess:append "sI"

-- go to previous/next line with h,l,left arrow and right arrow
-- when cursor reaches end/beginning of line
opt.whichwrap:append "<>[]hl"

-- disable some default providers
g.loaded_node_provider = 0
-- g.loaded_python3_provider = 0
g.loaded_perl_provider = 0
g.loaded_ruby_provider = 0

vim.env.PATH = table.concat({ vim.fn.stdpath "data", "mason", "bin" }, "/") .. ":" .. vim.env.PATH

-- WinBar only if more than one split
-- (if these two events will bug out a bit i'll add again "TextChanged" event)
vim.api.nvim_create_autocmd({ "WinEnter", "WinLeave" }, {
    callback = function()
        local buftype = vim.api.nvim_get_option_value("buftype", {buf = 0})
        if buftype == "terminal" or "prompt" or "nofile" then
            return
        end
        local win_amount = #vim.api.nvim_tabpage_list_wins(0)
        if win_amount <= 1 then
            o.winbar = ""
        else
            o.winbar = "%f %m"
        end
    end,
})

g.expand_pairs_list = {
    { "()" },
    { "[]" },
    { "{}" },
    { "><" },
    { "<>" },
    { "$$" },
}

require('vim._core.ui2').enable()
