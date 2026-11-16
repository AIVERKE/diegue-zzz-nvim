-- Gruvbox "warm": fiel a la paleta original de morhetz/gruvbox (dark, contraste medio)
-- Fondos marrones cálidos en lugar de grises neutros. Edita los colores a tu gusto.

local M = {}

M.base_30 = {
  white = "#ebdbb2", -- fg
  darker_black = "#1d2021", -- nvim-tree, telescope (bg0_h)
  black = "#282828", -- fondo del editor (bg0)
  black2 = "#32302f", -- bg0_s
  one_bg = "#3c3836", -- bg1
  one_bg2 = "#504945", -- bg2
  one_bg3 = "#665c54", -- bg3
  grey = "#665c54",
  grey_fg = "#7c6f64", -- bg4 (comentarios)
  grey_fg2 = "#928374", -- gray
  light_grey = "#a89984", -- fg4
  red = "#fb4934",
  baby_pink = "#cc241d",
  pink = "#d3869b",
  line = "#3c3836", -- separadores
  green = "#b8bb26",
  vibrant_green = "#98971a",
  nord_blue = "#83a598",
  blue = "#83a598",
  yellow = "#fabd2f",
  sun = "#fabd2f",
  purple = "#d3869b",
  dark_purple = "#b16286",
  teal = "#8ec07c",
  orange = "#fe8019",
  cyan = "#8ec07c",
  statusline_bg = "#32302f",
  lightbg = "#504945",
  pmenu_bg = "#fabd2f", -- elemento seleccionado en el autocompletado
  folder_bg = "#83a598",
}

M.base_16 = {
  base00 = "#282828", -- fondo
  base01 = "#3c3836",
  base02 = "#504945", -- selección
  base03 = "#7c6f64", -- comentarios
  base04 = "#bdae93",
  base05 = "#ebdbb2", -- texto
  base06 = "#d5c4a1",
  base07 = "#fbf1c7",
  base08 = "#fb4934", -- variables
  base09 = "#d3869b", -- números / constantes
  base0A = "#fabd2f", -- tipos / clases
  base0B = "#b8bb26", -- strings
  base0C = "#8ec07c", -- escapes / regex
  base0D = "#8ec07c", -- funciones
  base0E = "#fb4934", -- palabras clave
  base0F = "#fe8019", -- delimitadores
}

M.type = "dark"

M.polish_hl = {
  defaults = {
    Comment = { fg = M.base_30.grey_fg2, italic = true },
    CursorLineNr = { fg = M.base_30.yellow, bold = true },
    Visual = { bg = M.base_30.one_bg2 },
  },
  syntax = {
    Operator = { fg = M.base_30.orange },
  },
  treesitter = {
    ["@comment"] = { fg = M.base_30.grey_fg2, italic = true },
    ["@operator"] = { fg = M.base_30.orange },
    ["@keyword"] = { fg = M.base_30.red },
    ["@keyword.function"] = { fg = M.base_30.red },
    ["@keyword.return"] = { fg = M.base_30.red },
    ["@function"] = { fg = M.base_30.teal, bold = true },
    ["@function.call"] = { fg = M.base_30.teal },
    ["@function.builtin"] = { fg = M.base_30.orange },
    ["@variable"] = { fg = M.base_30.white },
    ["@variable.member"] = { fg = M.base_30.blue },
    ["@variable.parameter"] = { fg = M.base_30.white },
    ["@property"] = { fg = M.base_30.blue },
    ["@string"] = { fg = M.base_30.green },
    ["@number"] = { fg = M.base_30.purple },
    ["@boolean"] = { fg = M.base_30.purple },
    ["@constant"] = { fg = M.base_30.purple },
    ["@type"] = { fg = M.base_30.yellow },
    ["@type.builtin"] = { fg = M.base_30.yellow },
    ["@module"] = { fg = M.base_30.blue },
    ["@punctuation.bracket"] = { fg = M.base_30.light_grey },
  },
}

M = require("base46").override_theme(M, "gruvbox_warm")

return M
