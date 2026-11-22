-- Gruvbox Hard fiel a la especificación JSON provista
-- Contraste duro: fondo #1d2021, texto #ebdbb2 y acentos gruvbox

local M = {}

M.base_30 = {
  white = "#ebdbb2", -- editor fg [235, 219, 178]
  darker_black = "#141617", -- after_eof_bg [20, 22, 23]
  black = "#1d2021", -- editor bg [29, 32, 33]
  black2 = "#32302f", -- current_line_bg [50, 48, 47]
  one_bg = "#3c3836", -- popup_bg / tab_hover [60, 56, 54]
  one_bg2 = "#504945", -- selection_bg [80, 73, 69]
  one_bg3 = "#665c54", -- menu_border_fg [102, 92, 84]
  grey = "#665c54",
  grey_fg = "#7c6f64", -- line_number_fg [124, 111, 100]
  grey_fg2 = "#928374", -- comment [146, 131, 116]
  light_grey = "#a89984", -- punctuation_bracket [168, 153, 132]
  red = "#fb4934", -- keyword / diagnostic error [251, 73, 52]
  baby_pink = "#cc241d", -- status_error_indicator_bg [204, 36, 29]
  pink = "#d3869b", -- constant [211, 134, 155]
  line = "#3c3836", -- split_separator_fg [60, 56, 54]
  green = "#b8bb26", -- string [184, 187, 38]
  vibrant_green = "#98971a", -- indent_rainbow_2 [152, 151, 26]
  nord_blue = "#83a598", -- bracket_rainbow_1 / diagnostic info [131, 165, 152]
  blue = "#458588", -- indent_rainbow_1 [69, 133, 136]
  yellow = "#fabd2f", -- type / tab_active_fg [250, 189, 47]
  sun = "#d79921", -- match_bg [215, 153, 33]
  purple = "#d3869b",
  dark_purple = "#b16286", -- indent_rainbow_4 [177, 98, 134]
  teal = "#8ec07c", -- function / diagnostic hint [142, 192, 124]
  orange = "#fe8019", -- cursor / operator [254, 128, 25]
  cyan = "#689d6a", -- indent_rainbow_5 [104, 157, 106]
  statusline_bg = "#3c3836", -- status_bar_bg [60, 56, 54]
  lightbg = "#504945",
  pmenu_bg = "#fabd2f", -- menu_active_fg [250, 189, 47]
  folder_bg = "#83a598",
}

M.base_16 = {
  base00 = "#1d2021", -- editor bg (hard)
  base01 = "#32302f", -- current line / tab inactive
  base02 = "#504945", -- selección
  base03 = "#928374", -- comentarios
  base04 = "#a89984", -- puntuación / delimitadores
  base05 = "#ebdbb2", -- texto principal
  base06 = "#d5c4a1", -- UI fg
  base07 = "#fbf1c7", -- diff collision / highlight text
  base08 = "#fb4934", -- variables / tags / errores
  base09 = "#fe8019", -- operador / builtins
  base0A = "#fabd2f", -- tipos / búsqueda
  base0B = "#b8bb26", -- strings
  base0C = "#8ec07c", -- soporte / funciones
  base0D = "#83a598", -- identificadores
  base0E = "#d3869b", -- constantes / números
  base0F = "#d65d0e", -- indent_rainbow_6
}

M.type = "dark"

M.polish_hl = {
  defaults = {
    Normal = { fg = "#ebdbb2", bg = "#1d2021" },
    NormalFloat = { fg = "#ebdbb2", bg = "#3c3836" },
    FloatBorder = { fg = "#665c54", bg = "#3c3836" },
    Cursor = { fg = "#1d2021", bg = "#fe8019" },
    CursorLine = { bg = "#32302f" },
    CursorLineNr = { fg = "#fabd2f", bold = true },
    LineNr = { fg = "#7c6f64", bg = "#1d2021" },
    Visual = { bg = "#504945" },
    Search = { fg = "#1d2021", bg = "#d79921" },
    IncSearch = { fg = "#1d2021", bg = "#fe8019" },
    MatchParen = { fg = "#fe8019", bold = true },
    ColorColumn = { bg = "#32302f" },
    Whitespace = { fg = "#504945" },
    NonText = { fg = "#504945" },
    EndOfBuffer = { fg = "#141617", bg = "#141617" },
    WinSeparator = { fg = "#3c3836" },
    SignColumn = { fg = "#7c6f64", bg = "#1d2021" },
    StatusLine = { fg = "#d5c4a1", bg = "#3c3836" },
    StatusLineNC = { fg = "#7c6f64", bg = "#32302f" },
    Pmenu = { fg = "#ebdbb2", bg = "#3c3836" },
    PmenuSel = { fg = "#fabd2f", bg = "#504945", bold = true },
    PmenuSbar = { bg = "#32302f" },
    PmenuThumb = { bg = "#7c6f64" },
  },

  lsp = {
    DiagnosticError = { fg = "#fb4934" },
    DiagnosticWarn = { fg = "#fabd2f" },
    DiagnosticInfo = { fg = "#83a598" },
    DiagnosticHint = { fg = "#8ec07c" },
    DiagnosticVirtualTextError = { fg = "#fb4934", bg = "#332120" },
    DiagnosticVirtualTextWarn = { fg = "#fabd2f", bg = "#332e21" },
    DiagnosticVirtualTextInfo = { fg = "#83a598", bg = "#222c2d" },
    DiagnosticVirtualTextHint = { fg = "#8ec07c", bg = "#262f2a" },
  },

  git = {
    DiffAdd = { fg = "#fbf1c7", bg = "#2e3220" },
    DiffDelete = { fg = "#fbf1c7", bg = "#372120" },
    DiffChange = { fg = "#fbf1c7", bg = "#393221" },
    DiffText = { fg = "#fbf1c7", bg = "#42441f" },
    diffAdded = { fg = "#b8bb26" },
    diffRemoved = { fg = "#fb4934" },
    diffChanged = { fg = "#fabd2f" },
  },

  blankline = {
    IblIndent = { fg = "#3c3836" },
    IblScope = { fg = "#665c54" },
  },

  tbline = {
    TbTabOn = { fg = "#fabd2f", bg = "#1d2021", bold = true },
    TbTabOff = { fg = "#a89984", bg = "#32302f" },
    TbBufOn = { fg = "#fabd2f", bg = "#1d2021", bold = true },
    TbBufOff = { fg = "#a89984", bg = "#32302f" },
    TbBufOnClose = { fg = "#fb4934", bg = "#1d2021" },
    TbBufOffClose = { fg = "#7c6f64", bg = "#32302f" },
  },

  syntax = {
    Keyword = { fg = "#fb4934", bold = true },
    Statement = { fg = "#fb4934", bold = true },
    Conditional = { fg = "#fb4934", bold = true },
    Repeat = { fg = "#fb4934", bold = true },
    Function = { fg = "#8ec07c", bold = true },
    String = { fg = "#b8bb26" },
    Type = { fg = "#fabd2f" },
    Constant = { fg = "#d3869b" },
    Number = { fg = "#d3869b" },
    Boolean = { fg = "#d3869b" },
    Operator = { fg = "#fe8019" },
    Identifier = { fg = "#ebdbb2" },
    Comment = { fg = "#928374", italic = true },
    Special = { fg = "#fe8019" },
    Delimiter = { fg = "#a89984" },
  },

  treesitter = {
    ["@comment"] = { fg = "#928374", italic = true },

    ["@keyword"] = { fg = "#fb4934", bold = true },
    ["@keyword.function"] = { fg = "#fb4934", bold = true },
    ["@keyword.return"] = { fg = "#fb4934", bold = true },
    ["@keyword.conditional"] = { fg = "#fb4934", bold = true },
    ["@keyword.repeat"] = { fg = "#fb4934", bold = true },
    ["@keyword.operator"] = { fg = "#fe8019" },
    ["@keyword.import"] = { fg = "#fb4934", bold = true },

    ["@function"] = { fg = "#8ec07c", bold = true },
    ["@function.call"] = { fg = "#8ec07c" },
    ["@function.builtin"] = { fg = "#fe8019" },
    ["@function.method"] = { fg = "#8ec07c" },
    ["@function.method.call"] = { fg = "#8ec07c" },

    ["@variable"] = { fg = "#ebdbb2" },
    ["@variable.builtin"] = { fg = "#fe8019" },
    ["@variable.member"] = { fg = "#83a598" },
    ["@variable.parameter"] = { fg = "#ebdbb2" },
    ["@property"] = { fg = "#83a598" },
    ["@field"] = { fg = "#83a598" },

    ["@string"] = { fg = "#b8bb26" },
    ["@string.escape"] = { fg = "#fe8019" },
    ["@string.special"] = { fg = "#8ec07c" },

    ["@number"] = { fg = "#d3869b" },
    ["@boolean"] = { fg = "#d3869b" },
    ["@constant"] = { fg = "#d3869b" },
    ["@constant.builtin"] = { fg = "#fe8019" },
    ["@constant.macro"] = { fg = "#fe8019" },

    ["@type"] = { fg = "#fabd2f" },
    ["@type.builtin"] = { fg = "#fabd2f" },
    ["@type.definition"] = { fg = "#fabd2f" },
    ["@module"] = { fg = "#83a598" },
    ["@namespace"] = { fg = "#83a598" },

    ["@operator"] = { fg = "#fe8019" },
    ["@punctuation.bracket"] = { fg = "#a89984" },
    ["@punctuation.delimiter"] = { fg = "#a89984" },
    ["@punctuation.special"] = { fg = "#fe8019" },

    ["@tag"] = { fg = "#fb4934" },
    ["@tag.attribute"] = { fg = "#fabd2f" },
    ["@tag.delimiter"] = { fg = "#a89984" },
    ["@attribute"] = { fg = "#fe8019" },

    ["@diff.plus"] = { fg = "#b8bb26" },
    ["@diff.minus"] = { fg = "#fb4934" },
    ["@diff.delta"] = { fg = "#fabd2f" },

    RainbowDelimiterRed = { fg = "#fb4934" },
    RainbowDelimiterYellow = { fg = "#fabd2f" },
    RainbowDelimiterBlue = { fg = "#83a598" },
    RainbowDelimiterOrange = { fg = "#fe8019" },
    RainbowDelimiterGreen = { fg = "#b8bb26" },
    RainbowDelimiterViolet = { fg = "#d3869b" },
    RainbowDelimiterCyan = { fg = "#8ec07c" },
  },
}

M = require("base46").override_theme(M, "gruvbox_hard")

return M
