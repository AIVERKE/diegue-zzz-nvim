require "nvchad.options"

local opt = vim.opt

-- Usamos el nombre directo del ejecutable
-- Windows lo encontrará si Git Bash está instalado correctamente
opt.shell = "bash.exe"
opt.shellcmdflag = "-c"
opt.shellredir = ">%s 2>&1"
opt.shellpipe = "2>&1 | tee"
opt.shellquote = ""
opt.shellxquote = ""

-- Muy importante para que no se confunda con las barras de carpetas
opt.shellslash = true

-- Portapapeles del sistema (usa win32yank)
opt.clipboard = "unnamedplus"
opt.relativenumber = true
