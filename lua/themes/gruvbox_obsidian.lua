-- Gruvbox "obsidian": misma paleta que la bóveda de Obsidian (Documents/Notes)
-- = tema "Obsidian gruvbox" + snippet "terminal-aesthetic":
--   fondo plano #1d2021 en todo (editor, sidebar, popups), texto #fbf1c7,
--   amarillo #fabd2f como acento (selección, pestaña activa, cursor),
--   bordes / barra de estado #3c3836, títulos markdown con los colores "neutral".

local c = {
  -- fondos
  dark0_hard = "#1d2021",
  dark0 = "#282828",
  dark0_soft = "#32302f",
  dark1 = "#3c3836",
  dark2 = "#504945",
  dark3 = "#665c54",
  dark4 = "#7c6f64",
  gray = "#928374",
  -- textos
  light0_hard = "#f9f5d7",
  light0 = "#fbf1c7",
  light1 = "#ebdbb2",
  light2 = "#d5c4a1",
  light3 = "#bdae93",
  light4 = "#a89984",
  -- bright
  red = "#fb4934",
  green = "#b8bb26",
  yellow = "#fabd2f",
  blue = "#83a598",
  purple = "#d3869b",
  aqua = "#8ec07c",
  orange = "#fe8019",
  -- neutral
  n_red = "#cc241d",
  n_green = "#98971a",
  n_yellow = "#d79921",
  n_blue = "#458588",
  n_purple = "#b16286",
  n_aqua = "#689d6a",
  n_orange = "#d65d0e",
}

local M = {}

M.base_30 = {
  white = c.light0,
  darker_black = c.dark0_hard, -- sidebar plano, igual que el editor
  black = c.dark0_hard,
  black2 = c.dark0_soft,
  one_bg = c.dark1,
  one_bg2 = c.dark2,
  one_bg3 = c.dark3,
  grey = c.dark3,
  grey_fg = c.dark4,
  grey_fg2 = c.gray,
  light_grey = c.light4,
  red = c.red,
  baby_pink = c.n_red,
  pink = c.purple,
  line = c.dark1,
  green = c.green,
  vibrant_green = c.n_green,
  nord_blue = c.blue,
  blue = c.blue,
  yellow = c.yellow,
  sun = c.n_yellow,
  purple = c.purple,
  dark_purple = c.n_purple,
  teal = c.aqua,
  orange = c.orange,
  cyan = c.aqua,
  statusline_bg = c.dark1,
  lightbg = c.dark2,
  pmenu_bg = c.yellow,
  folder_bg = c.light1,
}

M.base_16 = {
  base00 = c.dark0_hard,
  base01 = c.dark1,
  base02 = c.dark2,
  base03 = c.gray,
  base04 = c.light4,
  base05 = c.light0,
  base06 = c.light2,
  base07 = c.light0_hard,
  base08 = c.red,
  base09 = c.orange,
  base0A = c.yellow,
  base0B = c.green,
  base0C = c.aqua,
  base0D = c.blue,
  base0E = c.purple,
  base0F = c.n_orange,
}

M.type = "dark"

M.polish_hl = {
  defaults = {
    Normal = { fg = c.light0, bg = c.dark0_hard },
    NormalFloat = { fg = c.light0, bg = c.dark0_hard },
    FloatBorder = { fg = c.dark2, bg = c.dark0_hard },
    FloatTitle = { fg = c.yellow, bg = c.dark0_hard, bold = true },
    Cursor = { fg = c.dark0_hard, bg = c.yellow },
    CursorLine = { bg = c.dark1 },
    CursorLineNr = { fg = c.yellow, bold = true },
    LineNr = { fg = c.dark4 },
    SignColumn = { bg = c.dark0_hard },
    Visual = { fg = c.light0_hard, bg = c.dark2 },
    Search = { fg = c.dark0_hard, bg = c.n_yellow },
    IncSearch = { fg = c.dark0_hard, bg = c.yellow },
    CurSearch = { fg = c.dark0_hard, bg = c.yellow },
    MatchParen = { fg = c.yellow, bg = c.dark2, bold = true },
    ColorColumn = { bg = c.dark1 },
    Whitespace = { fg = c.dark2 },
    NonText = { fg = c.dark2 },
    EndOfBuffer = { fg = c.dark0_hard },
    WinSeparator = { fg = c.dark1 },
    StatusLine = { fg = c.light1, bg = c.dark1 },
    StatusLineNC = { fg = c.gray, bg = c.dark0_hard },
    Pmenu = { fg = c.light0, bg = c.dark0_hard },
    PmenuSel = { fg = c.dark0_hard, bg = c.yellow, bold = true },
    PmenuSbar = { bg = c.dark0_hard },
    PmenuThumb = { bg = c.dark2 },
    Directory = { fg = c.light1, bold = true },
    Title = { fg = c.yellow, bold = true },
    NvDashAscii = { fg = c.yellow }, -- dibujo de la pantalla de inicio
  },

  lsp = {
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.yellow },
    DiagnosticInfo = { fg = c.blue },
    DiagnosticHint = { fg = c.aqua },
  },

  git = {
    DiffAdd = { bg = "#2e3220" },
    DiffDelete = { bg = "#372120" },
    DiffChange = { bg = "#393221" },
    DiffText = { bg = "#42441f" },
    diffAdded = { fg = c.green },
    diffRemoved = { fg = c.red },
    diffChanged = { fg = c.yellow },
  },

  blankline = {
    IblIndent = { fg = c.dark1 },
    IblScope = { fg = c.dark3 },
  },

  -- pestañas como en Obsidian: activa en dark1 con texto amarillo
  tbline = {
    TblineFill = { bg = c.dark0_hard },
    TbFill = { bg = c.dark0_hard },
    TbBufOn = { fg = c.yellow, bg = c.dark1, bold = true },
    TbBufOff = { fg = c.gray, bg = c.dark0_hard },
    TbBufOnModified = { fg = c.orange, bg = c.dark1 },
    TbBufOffModified = { fg = c.orange, bg = c.dark0_hard },
    TbBufOnClose = { fg = c.red, bg = c.dark1 },
    TbBufOffClose = { fg = c.gray, bg = c.dark0_hard },
    TbTabOn = { fg = c.yellow, bg = c.dark1, bold = true },
    TbTabOff = { fg = c.gray, bg = c.dark0_hard },
  },

  -- árbol de archivos como el explorador de Obsidian
  nvimtree = {
    NvimTreeNormal = { fg = c.light1, bg = c.dark0_hard },
    NvimTreeNormalNC = { fg = c.light1, bg = c.dark0_hard },
    NvimTreeWinSeparator = { fg = c.dark1, bg = c.dark0_hard },
    NvimTreeFolderName = { fg = c.light1, bold = true },
    NvimTreeOpenedFolderName = { fg = c.light1, bold = true },
    NvimTreeEmptyFolderName = { fg = c.light1, bold = true },
    NvimTreeFolderIcon = { fg = c.gray },
    NvimTreeFolderArrowOpen = { fg = c.gray },
    NvimTreeFolderArrowClosed = { fg = c.gray },
    NvimTreeIndentMarker = { fg = c.dark2 },
    NvimTreeRootFolder = { fg = c.yellow, bold = true },
    NvimTreeCursorLine = { bg = c.dark2 },
    NvimTreeOpenedHL = { fg = c.yellow, bold = true },
    NvimTreeGitDirty = { fg = c.orange },
    NvimTreeGitNew = { fg = c.green },
    NvimTreeGitDeleted = { fg = c.red },
  },

  -- telescope como la paleta de comandos (fondo plano, borde dark2, selección amarilla)
  telescope = {
    TelescopeNormal = { fg = c.light0, bg = c.dark0_hard },
    TelescopeBorder = { fg = c.dark2, bg = c.dark0_hard },
    TelescopePromptNormal = { fg = c.light0, bg = c.dark0_hard },
    TelescopePromptBorder = { fg = c.dark2, bg = c.dark0_hard },
    TelescopePromptPrefix = { fg = c.yellow, bg = c.dark0_hard, bold = true },
    TelescopePromptTitle = { fg = c.dark0_hard, bg = c.yellow, bold = true },
    TelescopeResultsTitle = { fg = c.dark0_hard, bg = c.light1, bold = true },
    TelescopePreviewTitle = { fg = c.dark0_hard, bg = c.aqua, bold = true },
    TelescopeSelection = { fg = c.dark0_hard, bg = c.yellow, bold = true },
    TelescopeSelectionCaret = { fg = c.dark0_hard, bg = c.yellow },
    TelescopeMatching = { fg = c.red, bold = true },
  },

  syntax = {
    Keyword = { fg = c.red, bold = true },
    Statement = { fg = c.red, bold = true },
    Conditional = { fg = c.red, bold = true },
    Repeat = { fg = c.red, bold = true },
    Function = { fg = c.aqua, bold = true },
    String = { fg = c.green },
    Type = { fg = c.yellow },
    Constant = { fg = c.purple },
    Number = { fg = c.purple },
    Boolean = { fg = c.purple },
    Operator = { fg = c.orange },
    Identifier = { fg = c.light0 },
    Comment = { fg = c.gray, italic = true },
    Special = { fg = c.orange },
    Delimiter = { fg = c.light4 },
  },

  treesitter = {
    ["@comment"] = { fg = c.gray, italic = true },

    ["@keyword"] = { fg = c.red, bold = true },
    ["@keyword.function"] = { fg = c.red, bold = true },
    ["@keyword.return"] = { fg = c.red, bold = true },
    ["@keyword.conditional"] = { fg = c.red, bold = true },
    ["@keyword.repeat"] = { fg = c.red, bold = true },
    ["@keyword.import"] = { fg = c.red, bold = true },
    ["@keyword.operator"] = { fg = c.orange },

    ["@function"] = { fg = c.aqua, bold = true },
    ["@function.call"] = { fg = c.aqua },
    ["@function.builtin"] = { fg = c.orange },
    ["@function.method"] = { fg = c.aqua },
    ["@function.method.call"] = { fg = c.aqua },

    ["@variable"] = { fg = c.light0 },
    ["@variable.builtin"] = { fg = c.orange },
    ["@variable.member"] = { fg = c.blue },
    ["@variable.parameter"] = { fg = c.light1 },
    ["@property"] = { fg = c.blue },

    ["@string"] = { fg = c.green },
    ["@string.escape"] = { fg = c.orange },
    ["@string.special"] = { fg = c.aqua },

    ["@number"] = { fg = c.purple },
    ["@boolean"] = { fg = c.purple },
    ["@constant"] = { fg = c.purple },
    ["@constant.builtin"] = { fg = c.orange },

    ["@type"] = { fg = c.yellow },
    ["@type.builtin"] = { fg = c.yellow },
    ["@module"] = { fg = c.blue },

    ["@operator"] = { fg = c.orange },
    ["@punctuation.bracket"] = { fg = c.light4 },
    ["@punctuation.delimiter"] = { fg = c.light4 },
    ["@punctuation.special"] = { fg = c.orange },

    ["@tag"] = { fg = c.red },
    ["@tag.attribute"] = { fg = c.yellow },
    ["@tag.delimiter"] = { fg = c.light4 },

    -- Markdown con los mismos colores que las notas de Obsidian
    ["@markup.heading.1"] = { fg = c.n_red, bold = true },
    ["@markup.heading.2"] = { fg = c.n_yellow, bold = true },
    ["@markup.heading.3"] = { fg = c.n_green, bold = true },
    ["@markup.heading.4"] = { fg = c.n_aqua, bold = true },
    ["@markup.heading.5"] = { fg = c.n_blue, bold = true },
    ["@markup.heading.6"] = { fg = c.n_purple, bold = true },
    ["@markup.strong"] = { fg = c.n_yellow, bold = true },
    ["@markup.italic"] = { fg = c.n_yellow, italic = true },
    ["@markup.strikethrough"] = { fg = c.gray, strikethrough = true },
    ["@markup.raw"] = { fg = c.blue },
    ["@markup.raw.block"] = { fg = c.light0 },
    ["@markup.link"] = { fg = c.n_orange },
    ["@markup.link.label"] = { fg = c.n_orange },
    ["@markup.link.url"] = { fg = c.n_green, underline = true },
    ["@markup.list"] = { fg = c.light4 },
    ["@markup.list.checked"] = { fg = c.light4 },
    ["@markup.list.unchecked"] = { fg = c.light4 },
    ["@markup.quote"] = { fg = c.gray, italic = true },

    RainbowDelimiterRed = { fg = c.red },
    RainbowDelimiterYellow = { fg = c.yellow },
    RainbowDelimiterBlue = { fg = c.blue },
    RainbowDelimiterOrange = { fg = c.orange },
    RainbowDelimiterGreen = { fg = c.green },
    RainbowDelimiterViolet = { fg = c.purple },
    RainbowDelimiterCyan = { fg = c.aqua },
  },
}

M = require("base46").override_theme(M, "gruvbox_obsidian")

return M
