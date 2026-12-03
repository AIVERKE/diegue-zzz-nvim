-- Lo ejecuta lazygit (vía `nvim --clean -l`) al pulsar `e` dentro de :LazyGit.
-- Envía el archivo al nvim que abrió lazygit (dirección en $NVIM).
-- Ver lua/custom/lazygit_open.lua.

local file, line = arg[1], arg[2]
local addr = os.getenv "NVIM"
if not file or not addr then
  io.stderr:write "lazygit_open: falta el archivo o $NVIM\n"
  os.exit(1)
end

file = vim.fn.fnamemodify(file, ":p") -- relativo al repo -> absoluto

local ch = vim.fn.sockconnect("pipe", addr, { rpc = true })
vim.rpcrequest(ch, "nvim_exec_lua", "require('custom.lazygit_open').open(...)", { file, line })
vim.fn.chanclose(ch)
