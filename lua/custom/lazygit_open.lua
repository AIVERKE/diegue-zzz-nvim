-- Abrir archivos desde lazygit (`e`) en ESTE nvim en lugar de en uno anidado.
--
-- Cómo funciona:
--   1. lazygit.nvim arranca lazygit con un config extra (generado aquí) que cambia
--      el editor por `nvim --clean -l scripts/lazygit_open.lua <archivo> [línea]`.
--   2. Ese script se conecta a este nvim por $NVIM y llama a M.open().
--   3. M.open() cierra lazygit (le envía `q`) y, cuando su ventana se ha cerrado,
--      abre el archivo en la ventana donde estabas.

local M = {}

local pending = nil

local function lazygit_job()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].buftype == "terminal" and vim.api.nvim_buf_get_name(buf):match "lazygit" then
      return vim.b[buf].terminal_job_id
    end
  end
end

-- Llamado desde scripts/lazygit_open.lua
function M.open(file, line)
  pending = { file = file, line = tonumber(line) }
  vim.schedule(function()
    local job = lazygit_job()
    if job then
      vim.fn.chansend(job, "q") -- salir de lazygit; on_exit cierra la ventana flotante
    else
      M.flush()
    end
  end)
end

-- Abre el archivo pendiente (lo llama lazygit.nvim al cerrar lazygit)
function M.flush()
  if not pending then
    return
  end
  local p = pending
  pending = nil
  vim.schedule(function()
    if vim.fn.isdirectory(p.file) == 1 then
      vim.cmd.cd(vim.fn.fnameescape(p.file))
      pcall(function() require("nvim-tree.api").tree.open() end)
      return
    end
    vim.cmd.edit(vim.fn.fnameescape(p.file))
    if p.line then
      pcall(vim.api.nvim_win_set_cursor, 0, { p.line, 0 })
      vim.cmd "normal! zz"
    end
  end)
end

function M.setup()
  local script = vim.fn.stdpath "config" .. "/scripts/lazygit_open.lua"
  script = script:gsub("\\", "/")
  local open = ("nvim --clean -l \"%s\""):format(script)

  local yml = table.concat({
    "# Generado por lua/custom/lazygit_open.lua: no editar a mano",
    "os:",
    ("  edit: '%s {{filename}}'"):format(open),
    ("  editAtLine: '%s {{filename}} {{line}}'"):format(open),
    "  editAtLineAndWait: 'nvim +{{line}} {{filename}}'",
    ("  openDirInEditor: '%s {{dir}}'"):format(open),
    "  editInTerminal: false",
    "",
  }, "\n")
  local yml_path = vim.fn.stdpath "state" .. "/lazygit-nvim.yml"
  vim.fn.mkdir(vim.fn.fnamemodify(yml_path, ":h"), "p")
  vim.fn.writefile(vim.split(yml, "\n"), yml_path)

  -- lazygit.nvim: config normal de lazygit + el nuestro encima
  local files = {}
  local user_cfg = vim.fn.expand "$LOCALAPPDATA/lazygit/config.yml"
  if vim.fn.filereadable(user_cfg) == 1 then
    table.insert(files, user_cfg)
  end
  table.insert(files, yml_path)
  vim.g.lazygit_use_custom_config_file_path = 1
  vim.g.lazygit_config_file_path = files
  vim.g.lazygit_on_exit_callback = M.flush
end

return M
