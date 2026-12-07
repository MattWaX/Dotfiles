vim.g.colors_name = "base16"

vim.o.termguicolors = false

local function colorscheme(groups)
    for name, spec in pairs(groups) do
        vim.api.nvim_set_hl(0, name, spec)
    end
end

colorscheme {
    -- General --
    Normal = { ctermfg = "Grey", ctermbg = "Black" },
    Visual = { cterm = { reverse = true } },
    Search = { ctermfg = "Grey", ctermbg = "DarkYellow" },
    CurSearch = { ctermfg = "Grey", ctermbg = "DarkYellow" },
    Substitute = { link = "Search" },
    IncSearch = { link = "Search" },
    NonText = { ctermfg = "DarkGrey" },
    Whitespace = { link = "NonText" },
    LineNr = { ctermfg = "DarkMagenta" },
    CursorLineNr = { cterm = { bold = true } },
    ErrorMsg = { ctermfg = "Red" },
    MatchParen = { ctermfg = "Blue", cterm = { bold = true } },
    Title = { ctermfg = "Green", bold = true },
    DiffAdd = { ctermfg = "Blue" },
    DiffDelete = { ctermfg = "Red" },
    DiffChange = { link = "Normal" },
    DiffText = { link = "DiffAdd" },

    -- UI --
    Pmenu = { link = "Title" },
    PmenuSel = { cterm = { reverse = true } },
    PmenuExtra = { ctermfg = "Magenta" },
    PmenuExtraSel = { cterm = { reverse = true } },
    PmenuThumb = { ctermfg = "DarkGreen" },
    PmenuMatch = { ctermfg = "Cyan" },
    MoreMsg = { ctermbg = "Red" },
    -- StatusLine = { ctermfg = 0, ctermbg = 7 },
    -- StatusLineNC = { ctermfg = 8, ctermbg = 0 },
    VertSplit = { ctermfg = "Green" },

    -- Code --
    Error = { link = "ErrorMsg" },
    Comment = { link = "NonText" },
    Special = { ctermfg = "Cyan" },
    Statement = { ctermfg = "Yellow" },
    Constant = { ctermfg = "Red" },
    Identifier = { ctermfg = "Gray" },
    String = { ctermfg = "Green" },
    Function = { ctermfg = "Magenta", cterm = { bold = true } },
    Type = { ctermfg = "DarkMagenta" },
    PreProc = { ctermfg = "DarkRed" },
    Todo = { ctermfg = "Gray", ctermbg = "DarkYellow", bold = true },
    Directory = { ctermfg = "Yellow" },
    DiagnosticError = { ctermfg = "Red" },
    DiagnosticWarn = { ctermfg = "Yellow" },
    DiagnosticInfo = { ctermfg = "Blue" },
    DiagnosticHint = { ctermfg = "Cyan" },
    DiagnosticOk = { ctermfg = "Green" },
    DiagnosticUnderlineError = { undercurl = true },
    DiagnosticUnderlineWarn = { undercurl = true },
    DiagnosticUnderlineInfo = { undercurl = true },
    DiagnosticUnderlineHint = { undercurl = true },
    DiagnosticUnderlineOk = { undercurl = true },
}
