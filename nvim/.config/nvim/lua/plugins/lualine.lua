local mode = {
    "mode",
    fmt = function(str)
        return " " .. str
    end,
}

local filename = {
    "filename",
    file_status = true, -- displays file status (readonly status, modified status)
    path = 1, -- 0 = just filename, 1 = relative path, 2 = absolute path
}

local lsp_status = {
    "lsp_status",
    icon = "", -- f013
    symbols = {
        -- Standard unicode symbols to cycle through for LSP progress:
        spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" },
        -- Standard unicode symbol for when LSP is done:
        done = "",
        -- Delimiter inserted between LSP names:
        separator = " ",
    },
    -- List of LSP names to ignore (e.g., `null-ls`):
    ignore_lsp = {},
}

local hide_in_width = function()
    return vim.fn.winwidth(0) > 100
end

local diagnostics = {
    "diagnostics",
    sources = { "nvim_diagnostic" },
    sections = { "error", "warn" },
    symbols = { error = " ", warn = " ", info = " ", hint = " " },
    colored = false,
    update_in_insert = false,
    always_visible = false,
    cond = hide_in_width,
}

local diff = {
    "diff",
    colored = false,
    symbols = { added = "+", modified = "~", removed = "-" }, -- changes diff symbols
    cond = hide_in_width,
}

local base16 = {
    normal = {
        a = { fg = "Black", bg = "Blue", gui = "bold" }, -- mode:  black on blue
        b = { fg = "Grey", bg = "Black" }, -- file:  silver on black
        c = { fg = "Grey", bg = "Black" }, -- lsp:   silver on black
    },
    insert = { a = { fg = "Black", bg = "Green", gui = "bold" } }, -- green
    visual = { a = { fg = "Black", bg = "Magenta", gui = "bold" } }, -- magenta
    replace = { a = { fg = "Black", bg = "Red", gui = "bold" } }, -- red
    command = { a = { fg = "Black", bg = "Yellow", gui = "bold" } }, -- yellow
    terminal = { a = { fg = "Black", bg = "Green", gui = "bold" } },
    inactive = {
        a = { fg = "Grey", bg = "Black", gui = "bold" },
        b = { fg = "Grey", bg = "Black" },
        c = { fg = "Grey", bg = "Black" },
    },
}

require("lualine").setup {
    options = {
        icons_enabled = true,
        theme = base16, -- Set theme based on environment variable
        -- theme = "pywal",
        section_separators = { left = "", right = "" },
        component_separators = { left = "", right = "" },
        disabled_filetypes = { "alpha" },
        always_divide_middle = true,
        globalstatus = true,
    },
    sections = {
        lualine_a = { mode },
        lualine_b = { filename },
        lualine_c = { lsp_status },
        lualine_x = {
            diagnostics,
            diff,
            { "encoding", cond = hide_in_width },
            { "filetype", cond = hide_in_width },
        },
        lualine_y = { "location" },
        lualine_z = { "progress" },
    },
    inactive_sections = {
        lualine_a = { mode },
        lualine_b = { filename },
        lualine_c = {},
        lualine_x = {},
        lualine_y = { "location" },
        lualine_z = { "progress" },
    },
    tabline = {
        lualine_a = {
            {
                "buffers",
                filetype_names = {
                    oil = "",
                },
                symbols = {
                    modified = " [+]",
                    alternate_file = "#",
                    directory = "",
                },
            },
        },
        lualine_b = {},
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = {},
    },
    extensions = { "quickfix", "oil", "mason", "man", "nvim-dap-ui" },
}
